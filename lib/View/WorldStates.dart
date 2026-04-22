import 'package:covid_19_flutter_app/Model/WorldStatesModel.dart';
import 'package:covid_19_flutter_app/Services/StatesServices.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

class WorldStatesScreen
    extends StatefulWidget {
  const WorldStatesScreen({Key? key})
    : super(key: key);

  @override
  State<WorldStatesScreen>
  createState() =>
      _WorldStatesScreenState();
}

class _WorldStatesScreenState
    extends State<WorldStatesScreen>
    with TickerProviderStateMixin {
  late final AnimationController
  controller = AnimationController(
    duration: const Duration(
      seconds: 3,
    ),
    vsync: this,
  )..repeat();

  final colorList = <Color>[
    const Color(0xff4285F4),
    const Color(0xff1aa260),
    const Color(0xffde5246),
  ];

  @override
  Widget build(BuildContext context) {
    StatesService statesService =
        StatesService();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height:
                  MediaQuery.of(
                    context,
                  ).size.height *
                  0.01,
            ),
            FutureBuilder(
              future: statesService
                  .fetchWorldStatesRecords(),
              builder:
                  (
                    context,
                    AsyncSnapshot<
                      WorldStatesModel
                    >
                    snapshot,
                  ) {
                    if (snapshot
                        .hasData) {
                      return Expanded(
                        flex: 1,
                        child: SpinKitFadingCircle(
                          color: Colors
                              .white,
                          size: 50,
                          controller:
                              controller,
                        ),
                      );
                    } else {
                      return Column(
                        children: [
                          PieChart(
                            dataMap: {
                              "Total": (snapshot
                                  .data!
                                  .cases!
                                  .toDouble()),

                              "Recovered": (snapshot
                                  .data!
                                  .recovered!
                                  .toDouble()),
                              "Deaths": (snapshot
                                  .data!
                                  .deaths!
                                  .toDouble()),
                            },
                            chartRadius:
                                MediaQuery.of(
                                  context,
                                ).size.width /
                                3.2,
                            chartValuesOptions:
                                const ChartValuesOptions(
                                  showChartValuesInPercentage:
                                      true,
                                ),
                            legendOptions: const LegendOptions(
                              legendPosition:
                                  LegendPosition
                                      .left,
                            ),
                            animationDuration:
                                Duration(
                                  milliseconds:
                                      1200,
                                ),
                            chartType:
                                ChartType
                                    .ring,
                            colorList:
                                colorList,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.all(
                                  15.0,
                                ),
                            child: Card(
                              child: Column(
                                children: [
                                  ReusableRow(
                                    title:
                                        "Total",
                                    value:
                                        snapshot.data!.cases.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Recovered",
                                    value:
                                        snapshot.data!.recovered.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Death",
                                    value:
                                        snapshot.data!.deaths.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Active",
                                    value:
                                        snapshot.data!.active.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Critical",
                                    value:
                                        snapshot.data!.critical.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Today Recoverd",
                                    value:
                                        snapshot.data!.todayRecovered.toString(),
                                  ),
                                  ReusableRow(
                                    title:
                                        "Today Deaths",
                                    value:
                                        snapshot.data!.todayDeaths.toString(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap:
                                () {},
                            child: Container(
                              height:
                                  50,
                              decoration: BoxDecoration(
                                color: Colors
                                    .green,
                                borderRadius:
                                    BorderRadius.circular(
                                      10,
                                    ),
                              ),
                              child: Center(
                                child: Text(
                                  "Track Countris",
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }
                  },
            ),
          ],
        ),
      ),
    );
  }
}

class ReusableRow
    extends StatelessWidget {
  String title, value;

  ReusableRow({
    Key? key,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 10,
        top: 10,
        right: 10,
        bottom: 5,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [
              Text(title),
              Text(value),
            ],
          ),
          SizedBox(height: 5),
          Divider(),
        ],
      ),
    );
  }
}
