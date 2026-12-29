//
//  BillDetailModel.m
//  StandardApplication
//
//  Created by DTiOS on 2021/11/6.
//  Copyright © 2021 DTiOS. All rights reserved.
//

#import "BillDetailModel.h"

@implementation BookDateModel
- (NSString *)priceString
{
    float price = _price / 100;
    NSString *rentString = [NSString stringWithFormat:@"¥%.2f",price];
    return rentString;
}
@end

@implementation BillDetailModel

- (NSString *)totalString
{
    float price = _total / 100;
    NSString *rentString = [NSString stringWithFormat:@"¥%.2f",price];
    return rentString;
}

- (NSString *)incomeString
{
    float price = _income / 100;
    NSString *rentString = [NSString stringWithFormat:@"¥%.2f",price];
    return rentString;
}

- (NSString *)priceString
{
    float price = _price / 100;
    NSString *rentString = [NSString stringWithFormat:@"¥%.2f",price];
    return rentString;
}

- (NSString *)lateString
{
    float price = _late / 100;
    NSString *rentString = [NSString stringWithFormat:@"¥%.2f",price];
    return rentString;
}

- (BOOL)isPayDisabled
{
    return _pay_disabled == 1 || _cancel_status == 1 || _cancel_status == 2;
}

- (NSString *)payDisabledReasonText
{
    if (_pay_disabled_reason && _pay_disabled_reason.length > 0) {
        return _pay_disabled_reason;
    }
    if (_cancel_status == 1) {
        return @"该合同正在撤销审批中，暂不可付款";
    }
    if (_cancel_status == 2) {
        return @"该合同已撤销，不可付款";
    }
    return @"";
}

@end
