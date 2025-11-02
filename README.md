# Lab 1 — Image as a 2D Signal (Sampling, Quantization, Histograms, Enhancement)

> **Submission rule:** Include **screenshots** and **short explanations** for each section in your GitHub. Submit **only the GitHub URL**.

This repo contains a single MATLAB script that demonstrates the required concepts. Optional parts have been skipped as instructed.

---

## Files
- `lab1_image_2d_signal.m` — main script (creates and saves all required figures).
- `figures/` — PNG images saved automatically when you run the script.

---

## How to Run
1. Place `lab1_image_2d_signal.m` in a folder that contains **`peppers.png`**.  
   If unavailable, the script **falls back to `cameraman.tif`**. You may also place any other image and adjust the filename.
2. Open MATLAB and run:
   ```matlab
   lab1_image_2d_signal
   ```
3. After it finishes, check the `figures/` folder for the screenshots to include in your README.

---

## What to Include in Your GitHub README (Short Explanations)
*(Use the saved images in `figures/` as your screenshots.)*

### 0) Load and Inspect (Required)
- Screenshot: `original_rgb.png`, `grayscale.png`
- Short note: Report **class**, **min/max**, and **size** printed in the MATLAB command window.

### 1) Quantization & Bit-Depth (Required)
- Screenshot: `quantization_montage.png`
- Short note: Explain how **lower bit-depth** (~6-bit, ~4-bit) increases **visible banding/posterization**.

### 2) Histogram & Contrast Stretching (Required)
- Screenshots: `histograms.png`, `contrast_montage.png`
- Short note: Contrast stretching is a **linear remapping** of intensities (dynamic range → contrast). Describe how the **histogram spreads** toward the full range and how this reveals details.

### 3) Gamma Correction (Required)
- Screenshot: `gamma_montage.png`
- Short note: **Gamma is nonlinear**. State that `gamma < 1` **brightens** shadows; `gamma > 1` **darkens** highlights. Contrast this with linear contrast stretching.

### 4) Sampling & Aliasing (Required)
- Screenshot: `sampling_montage.png`
- Short note: **Sampling ↔ resize**. Aggressive downsampling (10%) violates **Nyquist**, causing high-frequency content to **alias** (jaggies/patterns) when upscaled back.

---

## Mapping Cheatsheet (Emphasize in your notes)
- **Quantization → Bit-depth** (level count; step size).
- **Dynamic Range → Contrast** (linear stretch like `imadjust(I,[a b],[0 1])`).
- **Sampling → Resize** (e.g., downsample with `imresize` and observe aliasing).
- **Gamma** is **nonlinear**; contrast stretching is **linear**.

---

## MATLAB Version
Tested on MATLAB R2022b+. The script attempts `exportgraphics` first and falls back to `saveas` automatically.
