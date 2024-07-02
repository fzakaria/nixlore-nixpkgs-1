From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: add missing substitutions in glfw3
Date: Tue, 02 Jul 2024 05:36:22 +0000
Message-ID: <323510.c2201974507@nixpkgs.nixlore.dev>
In-Reply-To: <323510@nixpkgs.nixlore.dev>
References: <323510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323510#issuecomment-2201974507
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipped orca-slicer and blender, taking too long to build.

Result of `nixpkgs-review pr 323510` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- arrayfire
- chickenPackages_5.chickenEggs.hypergiant
- cudaPackages.cuda-samples
- cudaPackages_10.cuda-samples
- cudaPackages_11.cuda-samples
- forge
- libsForQt5.mapbox-gl-native
- linux-wallpaperengine
- plasma5Packages.mapbox-gl-native
- python312Packages.torchrl
- python312Packages.torchrl.dist
- tests.cuda.cudaPackages.cuda-samples
- tests.cuda.cudaPackages_10.cuda-samples
- tests.cuda.cudaPackages_10_0.cuda-samples
- tests.cuda.cudaPackages_10_1.cuda-samples
- tests.cuda.cudaPackages_10_2.cuda-samples
- tests.cuda.cudaPackages_11.cuda-samples
- tests.cuda.cudaPackages_11_0.cuda-samples
- tests.cuda.cudaPackages_11_1.cuda-samples
- tests.cuda.cudaPackages_11_2.cuda-samples
- tests.cuda.cudaPackages_11_3.cuda-samples
- tests.cuda.cudaPackages_11_4.cuda-samples
- tests.cuda.cudaPackages_11_5.cuda-samples
- tests.cuda.cudaPackages_11_6.cuda-samples
- tests.cuda.cudaPackages_11_8.cuda-samples
- tests.cuda.cudaPackages_12.cuda-samples
- tests.cuda.cudaPackages_12_0.cuda-samples
- tests.cuda.cudaPackages_12_1.cuda-samples
- tests.cuda.cudaPackages_12_2.cuda-samples
- tests.cuda.cudaPackages_12_3.cuda-samples

  3 packages failed to build:

- icesl
- python311Packages.shimmy
- python311Packages.shimmy.dist

  84 packages built:

- _2ship2harkinian
- bambu-studio
- bambu-studio.debug
- blackshades
- bottles
- bottles-unwrapped
- cemu
- chickenPackages_5.chickenEggs.glfw3
- cpu-x
- djv
- eepers
- embree
- embree2
- esshader
- famistudio
- glfw (glfw3)
- goxel
- gr-framework
- heroic
- hmcl
- idrisPackages.glfw
- imgui
- imgui.lib
- imhex
- imnodes
- imnodes.dev
- implot
- io
- librealsense-gui
- librealsense-gui.dev
- libsForQt5.mapbox-gl-qml (plasma5Packages.mapbox-gl-qml)
- libsForQt5.maplibre-gl-native (plasma5Packages.maplibre-gl-native)
- mangohud
- mangohud.doc
- mangohud.man
- meshlab
- midivisualizer
- mlx42
- mmlgui
- monado
- mujoco
- opencomposite-helper
- openmvs
- openusd
- pixelnuke
- portablemc
- portablemc.dist
- prismlauncher
- pure-maps
- python311Packages.dm-control
- python311Packages.dm-control.dist
- python311Packages.glfw
- python311Packages.glfw.dist
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.openusd
- python311Packages.pymeshlab (python312Packages.pymeshlab)
- python311Packages.raylib-python-cffi
- python311Packages.raylib-python-cffi.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.glfw
- python312Packages.glfw.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- sbclPackages.kons-9
- sdrpp
- snekim
- sony-headphones-client
- space-station-14-launcher
- taisei
- tev
- tracy
- tracy-x11
- vcv-rack
- vk-bootstrap
- vk-bootstrap.dev
- vkdt
- vlang
- wlay
