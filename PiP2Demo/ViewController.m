//
//  ViewController.m
//  PiP2Demo
//
//  Created by zd on 24/6/2026.
//

#import "ViewController.h"
#import <AVKit/AVKit.h>
#import "ContentView.h"

@interface ViewController ()

@property (nonatomic, strong) NSTimer *updateTimer;
@property (nonatomic, strong) ContentView *contentView;
@property (nonatomic, strong) AVPictureInPictureController *pipController;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (IBAction)init_act:(UIButton *)sender {
    if (![AVPictureInPictureController isPictureInPictureSupported]) {
        NSLog(@"当前设备不支持画中画");
        return;
    }
    
    // 使用 AVPictureInPictureVideoCallViewController 的新特性
    AVPictureInPictureVideoCallViewController *pipVideoCallVC = [[AVPictureInPictureVideoCallViewController alloc] init];
    pipVideoCallVC.preferredContentSize = CGSizeMake(300, 200);
    
    self.contentView = [[ContentView alloc] initWithFrame:CGRectMake(0, 0, 300, 200)];
    [pipVideoCallVC.view addSubview:self.contentView];
    
    // 创建 AVPictureInPictureController.ContentSource
    AVPictureInPictureControllerContentSource *contentSource =
    [[AVPictureInPictureControllerContentSource alloc] initWithActiveVideoCallSourceView:self.view
                                                                   contentViewController:pipVideoCallVC];
    
    // 初始化画中画控制器
    self.pipController = [[AVPictureInPictureController alloc] initWithContentSource:contentSource];
    //    self.pipController.canStartPictureInPictureAutomaticallyFromInline = YES; // 允许自动切入
}

- (IBAction)start_act:(UIButton *)sender {
    [self.pipController startPictureInPicture];
}

- (IBAction)close_pip_act:(UIButton *)sender {
    [self.pipController stopPictureInPicture];
}

- (IBAction)update_data:(UIButton *)sender {
    if (self.updateTimer) {
        [self.updateTimer invalidate];
    }
    __block NSInteger count = 0;
    self.updateTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer * _Nonnull timer) {
        count++;
        NSString *statusText = [NSString stringWithFormat:@"后台运行中...\n动态数据: %ld", (long)count];
        dispatch_async(dispatch_get_main_queue(), ^{
            self.contentView.infoLabel.text = statusText;
        });
    }];
}

@end
