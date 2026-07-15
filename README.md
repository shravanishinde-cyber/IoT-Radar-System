## IoT-Radar-System
 IoT Based Radar System using Arduino Uno and Ultrasonic Sensor

## Overview

The IoT-Based Radar System is a simple object detection project developed using an Arduino Uno, an HC-SR04 ultrasonic sensor, and a servo motor. The ultrasonic sensor continuously scans the surrounding area by rotating with the servo motor and measures the distance of nearby objects. The collected data is sent to a computer through serial communication, where it is displayed as a radar interface using Processing.

## Features

* Detects objects using an ultrasonic sensor.
* Rotates the sensor using a servo motor for 180° scanning.
* Measures the distance between the sensor and objects.
* Displays detected objects in a radar-style graphical interface.
* Uses real-time serial communication between Arduino and Processing.

## Components Used

* Arduino Uno
* HC-SR04 Ultrasonic Sensor
* Servo Motor (SG90)
* Breadboard
* Jumper Wires
* USB Cable

## Software Used

* Arduino IDE
* Processing IDE

## Working Principle

1. The servo motor rotates the ultrasonic sensor from 0° to 180° and back.
2. At each angle, the ultrasonic sensor measures the distance to any object in front of it.
3. Arduino sends the angle and distance values to the computer through the serial port.
4. The Processing application receives the data and displays it as a radar screen, showing the position of detected objects in real time.

## Applications

* Object detection
* Obstacle monitoring
* Robotics
* Educational IoT projects
* Basic surveillance systems

## Future Improvements

* Add wireless communication using ESP8266 or ESP32.
* Store scan data in the cloud.
* Improve scanning accuracy with advanced sensors.
* Develop a mobile application for monitoring.
* Add audible alerts when an object is detected.

## Author

Shravani Shinde

B.Tech Computer Science Engineering Student
