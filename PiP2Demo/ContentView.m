//
//  ContentView.m
//  PiP2Demo
//
//  Created by zd on 24/6/2026.
//

#import "ContentView.h"

@implementation ContentView

-(instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.frame = frame;
        // 初始化你想在悬浮窗里展示的 UI
        self.infoLabel = [[UILabel alloc] initWithFrame:frame];
        //        self.infoLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        //        self.infoLabel.textAlignment = NSTextAlignmentLeft;
        self.infoLabel.textColor = [UIColor whiteColor];
        self.infoLabel.font = [UIFont boldSystemFontOfSize:16];
        self.infoLabel.numberOfLines = 0;
        self.infoLabel.text = @"这是悬浮窗内容\n支持后台跨App显示";
        [self addSubview:self.infoLabel];
    }
    return self;
}

@end
