// Stride QA test data (desktop app kit). Safe to delete after testing.
@IsTest
private class AppQA_DiscountServiceTest {
    @IsTest
    static void discountByTier() {
        Assert.areEqual(20, AppQA_DiscountService.discountFor('Gold'));
        Assert.areEqual(10, AppQA_DiscountService.discountFor('Silver'));
        Assert.areEqual(5, AppQA_DiscountService.discountFor('Bronze'));
        Assert.areEqual(0, AppQA_DiscountService.discountFor(null));
    }

    @IsTest
    static void priceAfterDiscount() {
        Assert.areEqual(80, AppQA_DiscountService.priceAfterDiscount(100, 'Gold'));
        Assert.isNull(AppQA_DiscountService.priceAfterDiscount(null, 'Gold'));
    }

    @IsTest
    static void rulesForRegion() {
        insert new AppQA_Discount__c(Name = 'Test rule', Tier__c = 'Gold', Region__c = 'EMEA', Discount_Percent__c = 20);
        Assert.areEqual(1, AppQA_DiscountService.rulesForRegion('EMEA').size());
    }
}