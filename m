From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: add missing substitutions in glfw3
Date: Fri, 26 Jul 2024 13:16:51 +0000
Message-ID: <323510.c2252746496@nixpkgs.nixlore.dev>
In-Reply-To: <323510@nixpkgs.nixlore.dev>
References: <323510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323510#issuecomment-2252746496
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.hypergiant
- libsForQt5.mapbox-gl-native

  3 packages failed to build:

- bambu-studio
- bambu-studio.debug
- icesl

  73 packages built:

- _2ship2harkinian
- blackshades
- blender
- blender-hip
- blendfarm
- bottles
- bottles-unwrapped
- cemu
- chickenPackages_5.chickenEggs.glfw3
- cpu-x
- djv
- eepers
- embree
- embree2
- envision
- esshader
- famistudio
- glfw (glfw3)
- goxel
- gr-framework
- heroic
- hmcl
- imgui
- imgui.lib
- imhex
- imnodes
- imnodes.dev
- implot
- io
- librealsense-gui
- librealsense-gui.dev
- libsForQt5.mapbox-gl-qml
- libsForQt5.maplibre-gl-native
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
- orca-slicer
- orca-slicer.debug
- pixelnuke
- portablemc
- portablemc.dist
- prismlauncher
- pure-maps
- raylib
- raylib-games
- sbclPackages.cl-glfw
- sbclPackages.cl-glfw3
- sbclPackages.cl-glfw3-examples
- sbclPackages.kons-9
- sdrpp
- silice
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

icesl fails due to hash mismatch, and based on the logs bambu-studio doesn't seem like an actual failure but rather an OOM (especially since orca-slicer built fine...)

blender starts and runs fine as well, I think this is okay as-is
