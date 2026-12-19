Copyright (C) The LineageOS Project

Device configuration for motorola edge 70 fusion
================================================

The motorola edge 70 fusion (codenamed _"marvel"_) is a mid-range smartphone from Motorola.

## Device specifications

Basic   | Spec Sheet
-------:|:-------------------------
SoC     | Qualcomm SM7635 Snapdragon 7s Gen 3 ("volcano")
Kernel  | Linux 6.1 (GKI android14-6.1)
Shipped Android Version | 16

## Building

The device, vendor and kernel repositories are not part of the LineageOS
manifest yet. Install `git-lfs` first, the vendor repository stores the
firmware images under `radio/` with Git LFS.

```
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs --no-clone-bundle
```

Save this as `.repo/local_manifests/marvel.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
  <remote name="marvel" fetch="https://github.com/nexus7super-ship-it" revision="lineage-24.0" />

  <project path="hardware/motorola" name="LineageOS/android_hardware_motorola" remote="github" revision="lineage-24.0" />

  <project path="device/motorola/marvel" name="android_device_motorola_marvel" remote="marvel" />
  <project path="kernel/motorola/sm7635" name="android_kernel_motorola_sm7635" remote="marvel" />
  <project path="kernel/motorola/sm7635-devicetrees" name="android_kernel_motorola_sm7635-devicetrees" remote="marvel" />
  <project path="kernel/motorola/sm7635-modules" name="android_kernel_motorola_sm7635-modules" remote="marvel" />
  <project path="vendor/motorola/marvel" name="proprietary_vendor_motorola_marvel" remote="marvel" />
</manifest>
```

Then sync and build:

```
repo sync
source build/envsetup.sh
lunch lineage_marvel-cp2a-userdebug
m bacon
```

`breakfast marvel` does not work until the repositories are hosted by LineageOS.
