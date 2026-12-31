#import <UIKit/UIKit.h>

%hook UIViewController
- (void)viewDidAppear:(BOOL)animated {
    %orig;
    static BOOL shown = NO;
    if (shown) return;
    shown = YES;
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"Твик работает"
        message:nil preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}
%end
