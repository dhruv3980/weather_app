import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key, required this.weather});
  final Weather weather;

  String formatTime(int timestemp){
    final date = DateTime.fromMillisecondsSinceEpoch(timestemp*1000, isUtc: true).toLocal();

    return DateFormat('hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return  Stack(
        children: [
            Container(
                margin: EdgeInsets.all(16),
                padding:EdgeInsets.all(16),
                decoration:BoxDecoration(
                    color:Color.fromARGB(113,255,255,255),
                    borderRadius: BorderRadius.circular(20)

                ),

                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                        Lottie.asset(
                            weather.description.contains('rain')?
                            'assets/rainy.json'
                            :weather.description.contains('clear')?'assets/sun.json'
                            :'assets/sunset.json',


                            height:150,
                            width:150
                            
                        ),

                        Text(weather.cityName, style:Theme.of(context).textTheme.headlineSmall),

                        SizedBox(height:30),

                        Text('${weather.temperature.toStringAsFixed(1)} C', 
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight:FontWeight.bold),
                        ),
                          

                        SizedBox(height: 30,),

                        Text(weather.description, style:Theme.of(context).textTheme.titleMedium),

                        SizedBox(height:20),

                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                            

                            children: [
                                Column(
                                    children: [

                                         Icon(Icons.wb_sunny_outlined, color:Colors.orange),
                                         Text(
                                            'Sunrise',
                                             style:Theme.of(context).textTheme.bodyMedium
                                        ),
                                        Text(
                                            formatTime(weather.sunrise),
                                            style:Theme.of(context).textTheme.bodyMedium
                                        ),
                                        SizedBox(height:30),

                                        
                                    
                                    ],
                                ),

                                Column(
                                    children: [

                                         Icon(Icons.nights_stay_outlined, color:Colors.purple),
                                         Text(
                                            'SunSet',
                                             style:Theme.of(context).textTheme.bodyMedium
                                        ),
                                        Text(
                                            formatTime(weather.sunset),
                                            style:Theme.of(context).textTheme.bodyMedium
                                        ),
                                        SizedBox(height:30),

                                        
                                    
                                    ],
                                )
                               
                            ],

                        )

                    ],
                )
            )
        ],
    );
  }
}