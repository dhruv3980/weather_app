import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_services.dart';
import 'package:weather_app/widgets/weather_card.dart';


class HomeScreen
    extends
        StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<
    HomeScreen
  >
  createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends
        State<
          HomeScreen
        > {
  final WeatherServices
  _weatherServices =
      WeatherServices();
  bool
  _isLoading =
      false;

  Weather?
  _weather;

  final TextEditingController
  _cityController =
      TextEditingController();

  void
  _getWeather() async {
    setState(() {
      _isLoading=true;
    });

    try {
      final weather = await _weatherServices.fetchWeather(
        _cityController.text,
      );

      setState(
        () {
          _weather = weather;
          _isLoading = false;
        },
      );
    } catch (e) {
      setState(
        () {
          _isLoading = false;
        },
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Error fetching weather data",
          ),
        ),
      );
    }
  }

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          gradient:
              _weather !=
                      null &&
                  _weather!.description.toLowerCase().contains(
                    'rain',
                  )
              ? const LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.lightBlueAccent,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : _weather !=
                        null &&
                    _weather!.description.toLowerCase().contains(
                      'clear',
                    )
              ? const LinearGradient(
                  colors: [
                    Colors.orangeAccent,
                    Colors.blueAccent,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              : const LinearGradient(
                  colors: [
                    Colors.orangeAccent,
                    Colors.blueAccent,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
        ),

        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(
              16,
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Weather App',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(
                  height: 10,
                ),

                TextField(
                  controller: _cityController,
                  style: TextStyle(
                    color: Colors.white,
                  ),

                  decoration: InputDecoration(
                    hintText: "Enter Your Text ",
                    hintStyle: TextStyle(
                      color: Colors.white70,
                    ),
                    filled: true,
                    fillColor: Color.fromARGB(
                      110,
                      255,
                      255,
                      255,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        30,
                      ),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                  onPressed: _getWeather,
                  child: Text(
                    'Get Weather',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(
                      299,
                      125,
                      155,
                      170,
                    ),
                    foregroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        30,
                      ),
                    ),
                  ),
                ),

                if(_isLoading)
                Padding(padding: EdgeInsets.all(20), child:CircularProgressIndicator(color:Colors.white),),

                if(_weather!=null)
                  WeatherCard(weather:_weather!),

                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
