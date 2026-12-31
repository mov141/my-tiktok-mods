#import <UIKit/UIKit.h>

@interface MyMenu : NSObject
@end

@implementation MyMenu
+ (void)open:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    UIWindow *w = (UIWindow *)g.view;
    UIViewController *top = w.rootViewController;
    while (top.presentedViewController) top = top.presentedViewController;

    UIAlertController *m = [UIAlertController alertControllerWithTitle:@"Мой мод"
        message:nil preferredStyle:UIAlertControllerStyleAlert];
    [m addAction:[UIAlertAction actionWithTitle:@"Что в центре экрана?"
        style:UIAlertActionStyleDefault handler:^(UIAlertAction *a) {
        UIView *v = [w hitTest:w.center withEvent:nil];
        NSMutableString *s = [NSMutableString string];
        for (int i = 0; v && i < 12; i++, v = v.superview)
            [s appendFormat:@"%@\n", NSStringFromClass([v class])];
        UIPasteboard.generalPasteboard.string = s;
    }]];
    [m addAction:[UIAlertAction actionWithTitle:@"Закрыть"
        style:UIAlertActionStyleCancel handler:nil]];
    [top presentViewController:m animated:YES completion:nil];
}
@end

%hook UIWindow
- (void)becomeKeyWindow {
    %orig;
    static char added;
    if (objc_getAssociatedObject(self, &added)) return;
    objc_setAssociatedObject(self, &added, @YES, OBJC_ASSOCIATION_RETAIN);
    UILongPressGestureRecognizer *g = [[UILongPressGestureRecognizer alloc]
        initWithTarget:[MyMenu class] action:@selector(open:)];
    g.numberOfTouchesRequired = 3;
    [self addGestureRecognizer:g];
}
%end
