//
//  BillListTableViewCell.m
//  StandardApplication
//
//  Created by DTiOS on 2021/10/28.
//  Copyright © 2021 DTiOS. All rights reserved.
//

#import "BillListTableViewCell.h"
#import "MacroDefine.h"
#import "BillDetailViewController.h"

@implementation BillListTableViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (UIButton *)findPayButtonInView:(UIView *)view
{
    for (UIView *subview in view.subviews) {
        if ([subview isKindOfClass:[UIButton class]]) {
            return (UIButton *)subview;
        }
        UIButton *found = [self findPayButtonInView:subview];
        if (found) {
            return found;
        }
    }
    return nil;
}

- (void)setBillListModel:(BillListModel *)billListModel
{
    _billListModel = billListModel;
    _billInfoLab.numberOfLines = 0;
    BOOL disabled = [billListModel isPayDisabled];
    NSString *reason = [billListModel payDisabledReasonText];
    if (disabled && reason.length > 0) {
        _billInfoLab.text = [NSString stringWithFormat:@"账单名称    %@\n账单周期    %@ 至 %@\n不可付款    %@",_billListModel.name,_billListModel.start_date,_billListModel.end_date,reason];
    } else {
        _billInfoLab.text = [NSString stringWithFormat:@"账单名称    %@\n账单周期    %@ 至 %@",_billListModel.name,_billListModel.start_date,_billListModel.end_date];
    }
    _amountLab.text = NONullString(_billListModel.totalIncomeString);
    UIButton *payBtn = [self findPayButtonInView:self.contentView];
    if (payBtn) {
        [payBtn setTitle:(disabled ? @"不可支付" : @"立即支付") forState:UIControlStateNormal];
        payBtn.alpha = disabled ? 0.45f : 1.0f;
    }
}

- (IBAction)payBtnClick:(id)sender
{
    if ([_billListModel isPayDisabled]) {
        NSString *reason = [_billListModel payDisabledReasonText];
        if (reason.length > 0) {
            [MBProgressHUD showMessag:reason toView:[CommonUtils getCurrentViewController].view];
        }
        return;
    }
    BillDetailViewController *vc = [BillDetailViewController new];
    vc.b_id = _billListModel.b_id;
    [[CommonUtils getCurrentViewController].navigationController pushViewController:vc animated:YES];
}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
