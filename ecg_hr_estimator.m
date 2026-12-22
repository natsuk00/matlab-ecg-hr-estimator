fs = 200;                      % Sampling rate (Hz)
t = 0:1/fs:5;                  % 5 seconds of data
beat_period = 0.85;            % ~70.6 BPM spacing (s)
t_beat = mod(t, beat_period) - 0.15;

% Synthetic P-QRS-T complex (no toolbox 'ecg' function required)
ecg_clean = 0.15*exp(-((t_beat + 0.18)/0.025).^2) ...   % P wave
    - 0.20*exp(-((t_beat + 0.04)/0.012).^2) ...   % Q wave
    + 1.20*exp(-(t_beat/0.018).^2) ...             % R peak
    - 0.35*exp(-((t_beat - 0.045)/0.015).^2) ...  % S wave
    + 0.30*exp(-((t_beat - 0.22)/0.045).^2);       % T wave

% Add baseline wander (0.5 Hz) + 60 Hz power-line noise
noise = 0.25 * sin(2*pi*0.5*t) + 0.15 * sin(2*pi*60*t);
ecg_noisy = ecg_clean + noise;

% Bandpass filter (1-25 Hz) to isolate QRS complexes
[b, a] = butter(3, [1 25]/(fs/2), 'bandpass');
ecg_filtered = filtfilt(b, a, ecg_noisy);

% Detect R-peaks and compute heart rate
[peaks, locs] = findpeaks(ecg_filtered, 'MinPeakHeight', 0.6, 'MinPeakDistance', round(0.5*fs));
bpm = 60 / mean(diff(locs)/fs);
fprintf('Estimated Heart Rate: %.1f BPM (%d beats)\n', bpm, numel(peaks));

% Plot and save figure for GitHub
fig = figure('Visible', 'off');
subplot(2,1,1);
plot(t, ecg_noisy); title('Noisy ECG Signal'); xlabel('Time (s)'); ylabel('Amplitude');
subplot(2,1,2);
plot(t, ecg_filtered, 'b', t(locs), peaks, 'ro');
title(sprintf('Filtered ECG & R-Peaks (%.1f BPM)', bpm));
xlabel('Time (s)'); ylabel('Amplitude');
saveas(fig, 'ecg_analysis.png');