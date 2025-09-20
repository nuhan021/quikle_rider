import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:quikle_rider/custom_tab_bar/custom_tab_bar.dart';
import 'package:quikle_rider/features/all_orders/controllers/all_order_controller.dart';
import 'package:quikle_rider/features/all_orders/presentation/screen/all_order_single.dart';
import 'all_orders_combined.dart';

class AllOrders extends StatefulWidget {
  const AllOrders({super.key});

  @override
  State<AllOrders> createState() => _AllOrdersState();
}

class _AllOrdersState extends State<AllOrders> with SingleTickerProviderStateMixin {
  final AllOrdersController controller = Get.put(AllOrdersController());

  @override
  void initState() {
    super.initState();
    controller.tabController = TabController(length: 2, vsync: this);
    controller.tabController.addListener(() {
      if (!controller.tabController.indexIsChanging) {
        controller.selectedIndex.value = controller.tabController.index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomTabBar(
            currentIndex: 1,
            title: 'Orders',
            isOnline: controller.isOnline.value,
            onToggle: controller.toggleOnline,
          ),
          body: Padding(
            padding: EdgeInsets.only(top: 16.h, left: 16.w, right: 16.w),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => controller.changeTab(0),
                      child: Container(
                        width: 170.w,
                        height: 36.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: controller.selectedIndex.value == 0 ? Colors.black : Colors.white,
                          border: Border.all(color: Colors.black, width: 1.w),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          'Combined',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: controller.selectedIndex.value == 0 ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    GestureDetector(
                      onTap: () => controller.changeTab(1),
                      child: Container(
                        width: 170.w,
                        height: 36.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: controller.selectedIndex.value == 1 ? Colors.black : Colors.white,
                          border: Border.all(color: Colors.black, width: 1.w),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          'Single',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: controller.selectedIndex.value == 1 ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: TabBarView(
                    controller: controller.tabController,
                    children: const [AllOrdersCombined(), AllOrdersSingle()],
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  @override
  void dispose() {
    controller.tabController.dispose();
    super.dispose();
  }
}