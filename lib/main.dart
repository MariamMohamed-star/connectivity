import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

void main() {
  runApp(const ConnectivityApp());
}

class ConnectivityApp extends StatefulWidget {
  const ConnectivityApp({Key? key}) : super(key: key);

  @override
  State<ConnectivityApp> createState() => _ConnectivityAppState();
}

class _ConnectivityAppState extends State<ConnectivityApp> {

  @override
  void initState() {
    super.initState();
    checkConnectivity();
  }

  void checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();

    if (result.contains(ConnectivityResult.wifi)) {
      print('wifi');
    } else if (result.contains(ConnectivityResult.mobile)) {
      print('mobile');
    } else {
      print('no internet');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<List<ConnectivityResult>>(
        stream: Connectivity().onConnectivityChanged,
        builder: (context, snapshot) {
          final hasInternet = snapshot.hasData &&
              snapshot.data!.any(
                    (result) =>
                result == ConnectivityResult.wifi ||
                    result == ConnectivityResult.mobile,
              );

          return Scaffold(
            body: Center(
              child: hasInternet
                  ? const Text(
                'Internet Connection',
                style: TextStyle(fontSize: 18),
              )
                  : const Text(
                'No Internet Connection',
                style: TextStyle(fontSize: 18),
              ),
            ),
          );
        },
      ),
    );
  }
}
