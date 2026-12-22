Why I Built This:
I am an Electrical Engineering student interested in biomedical devices and embedded systems, and I wanted to practice working with real world physiological signals in MATLAB. When a sensor reads a heartbeat from the body, the signal almost never comes in clean. Simple things like breathing, slight movement, or nearby wall outlets add static that makes it hard to tell where each beat actually happens.

I built this quick script to simulate a messy heartbeat recording, clean up the static, and automatically count the person's heart rate in beats per minute.

How It Works:

1. Creating the Messy Signal: Since I did not use live hospital hardware for this test, I built a 5 second synthetic ECG heartbeat and layered two common types of interference on top of it: slow drift, like someone shifting around, and 60 Hz hum, the electrical noise that comes from standard power outlets.

2. Cleaning Up the Static: I used a bandpass filter from 1 to 25 Hz to strip away both the slow drift and the fast electrical hum while keeping the main heartbeat spikes intact and lined up in time.

3. Counting the Heart Rate: Once the signal was clean, I used peak detection to find each main heartbeat spike, measured the average time between beats, and converted that into BPM.

What It Outputs:

When you run ecg hr estimator.m, MATLAB prints the estimated heart rate in the Command Window:
Estimated Heart Rate: 70.6 BPM (6 beats)
