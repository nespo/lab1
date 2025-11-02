%% Lab 1: Image as a 2D Signal (Sampling, Quantization, Histograms, Enhancement)
% -------------------------------------------------------------------------
% Quick Notes (follow these in your report):
% - If 'peppers.png' is not available, use 'cameraman.tif' (or any local image).
% - Emphasize mapping: quantization -> bit-depth; dynamic range -> contrast; sampling -> resize.
% - Gamma is nonlinear; contrast stretching is linear remapping.
% - HOW TO SUBMIT: include screenshots and short explanations for each section in your GitHub. Submit only the GitHub URL.
% -------------------------------------------------------------------------
close all; clear; clc;

%% 0) Load and inspect an image (Required)
if exist('peppers.png','file')
    I_rgb = imread('peppers.png');
elseif exist('cameraman.tif','file')
    I_rgb = repmat(imread('cameraman.tif'),1,1,3); % fallback (replicate grayscale to 3-ch)
else
    error('Place peppers.png or cameraman.tif in the working folder.');
end

fh = figure; imshow(I_rgb); title('Original RGB');
ensure_outdir = @() (exist('figures','dir') || mkdir('figures'));
ensure_outdir(); save_png(fh,'figures/original_rgb.png');

% Convert to grayscale (luminance-like)
if size(I_rgb,3)==3
    I = rgb2gray(I_rgb);
else
    I = I_rgb;
end
fh = figure; imshow(I); title('Grayscale');
ensure_outdir(); save_png(fh,'figures/grayscale.png');

% Basic info printout
Imin = double(min(I(:)));
Imax = double(max(I(:)));
fprintf('Class: %s | Range: [%.0f, %.0f] | Size: %d x %d\n', ...
    class(I), Imin, Imax, size(I,1), size(I,2));

%% 1) Quantization and dynamic range (Required)
% Mapping note: quantization -> bit-depth (level count).
I8 = I;                                   % 8-bit (0..255)
I6 = uint8(floor(double(I)/4)*4);         % ~6 bits (step = 4)
I4 = uint8(floor(double(I)/16)*16);       % ~4 bits (step = 16)

fh = figure;
montage({I8, I6, I4}, 'Size', [1 3]);
title('Quantization: 8-bit | ~6-bit | ~4-bit');
ensure_outdir(); save_png(fh,'figures/quantization_montage.png');

%% 2) Histogram and contrast stretching (Required)
% Mapping note: dynamic range -> contrast (linear remap).
fh = figure;
subplot(1,2,1); imhist(I); title('Histogram (original)');

I_norm    = mat2gray(I);                   % scales to [0,1]
I_stretch = imadjust(I, [0.2 0.8], [0 1]); % linear stretch of mid-range
subplot(1,2,2); imhist(I_stretch); title('Histogram (stretched)');
ensure_outdir(); save_png(fh,'figures/histograms.png');

fh = figure;
montage({I, im2uint8(I_norm), im2uint8(I_stretch)}, 'Size', [1 3]);
title('Original | Normalized (mat2gray) | Contrast-stretched (imadjust)');
ensure_outdir(); save_png(fh,'figures/contrast_montage.png');

%% 3) Gamma correction (nonlinear amplitude scaling) (Required)
% Mapping note: Gamma is nonlinear (not a linear contrast change).
I_gamma_low  = imadjust(I, [], [], 0.6);  % gamma < 1 brightens shadows
I_gamma_high = imadjust(I, [], [], 1.6);  % gamma > 1 darkens highlights

fh = figure;
montage({I, I_gamma_low, I_gamma_high}, 'Size', [1 3]);
title('Gamma: original | \gamma=0.6 (brighten) | \gamma=1.6 (darken)');
ensure_outdir(); save_png(fh,'figures/gamma_montage.png');

%% 4) Sampling and aliasing (downsample then upsample) (Required)
% Mapping note: sampling -> resize (observe aliasing when under-sampling).
scale = 0.10;  % 10% of original size -> aggressive under-sampling
I_small = imresize(I, scale, 'nearest');                        % naive sampling
I_back  = imresize(I_small, [size(I,1), size(I,2)], 'nearest'); % back to original dims

fh = figure;
montage({I, I_small, I_back}, 'Size', [1 3]);
title('Original | Downsampled (10%) | Upscaled back (aliasing artifacts)');
ensure_outdir(); save_png(fh,'figures/sampling_montage.png');

%% 5) Reflections (add in README/report) (Required as short text, not code)
% 1) Bit-depth vs banding/posterization.
% 2) How contrast stretching changes the histogram and detail visibility.
% 3) Why aggressive downsampling causes aliasing (reference Nyquist).

%% ----------------------- Helper: save_png -------------------------------
function save_png(figHandle, outPath)
%SAVE_PNG Save a figure reliably as PNG (tries exportgraphics, then saveas).
    try
        exportgraphics(figHandle, outPath, 'Resolution', 150);
    catch
        try
            saveas(figHandle, outPath);
        catch ME
            warning('Could not save figure to %s: %s', outPath, ME.message);
        end
    end
end
