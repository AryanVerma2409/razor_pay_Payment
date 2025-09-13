import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentScreenPage extends StatefulWidget {
  const PaymentScreenPage({super.key});

  @override
  State<PaymentScreenPage> createState() => _PaymentScreenPageState();
}

class _PaymentScreenPageState extends State<PaymentScreenPage> {
  Razorpay? _razorpay;


  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    Fluttertoast.showToast(msg: "Success Payment : ${response.paymentId}",
    timeInSecForIosWeb: 4);
    // Do something when payment succeeds
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(msg: "Error Here: ${response.code} - ${response.message}",
        timeInSecForIosWeb: 4);
    // Do something when payment fails
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(msg: "External_Wallet Is: ${response.walletName}",
        timeInSecForIosWeb: 4);
    // Do something when an external wallet was selected
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _razorpay=Razorpay();
    _razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void makePayment()async{
    var options={
      'key':'rzp_test_KIFEypmvF1sbas',
      'amount':4000000,//rs2
      'name':"Rajat",
      'descriptions':'CPU',
      'prefill':{'contact':'+916378199299','email':"vermaaryan343@gmail.com"}
    };
    try{
      _razorpay?.open(options);
    }
    catch(e){
      debugPrint(e.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Page'),
      ),
      body: ListView(
        children: [
          Card(
            child: ListTile(leading: Image.asset('assets/images/cpu_server.jpg'),
              title: Text('CPU available to handel server.'),
              subtitle: Text('Mazak tha nhi chlta ye bilkul bhi.. Khrb h'),
              trailing: ElevatedButton(onPressed: (){
                print("Buy Now Clicked");
                makePayment();
              },
                child: Text("Buy Now"),
              ),
            ),
          )
        ],
      ),
    );
  }
}
