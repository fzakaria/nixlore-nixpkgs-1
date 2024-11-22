From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glfw3: general improvements
Date: Fri, 22 Nov 2024 15:45:18 +0000
Message-ID: <358007.c2494061764@nixpkgs.nixlore.dev>
In-Reply-To: <358007@nixpkgs.nixlore.dev>
References: <358007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358007#issuecomment-2494061764
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358007`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.hypergiant
- libsForQt5.mapbox-gl-native

  :x: 4 packages failed to build:

- icesl
- meshlab
- orca-slicer
- orca-slicer.debug

  :white_check_mark: 110 packages built:

- _2ship2harkinian
- bambu-studio
- bambu-studio.debug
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
- dxvk_2
- eepers
- embree
- embree2
- envision
- esshader
- famistudio
- glfw
- glfw3-minecraft
- gnuradioPackages.fosphor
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
- libsForQt5.maplibre-gl-native
- linux-wallpaperengine
- mangl
- mangohud
- mangohud.doc
- mangohud.man
- midivisualizer
- mlx42
- mmlgui
- monado
- mujoco
- openmvs
- openusd
- picocrypt
- pixelnuke
- portablemc
- portablemc.dist
- prismlauncher
- python311Packages.ale-py
- python311Packages.ale-py.dist
- python311Packages.dm-control
- python311Packages.dm-control.dist
- python311Packages.glfw
- python311Packages.glfw.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.minari
- python311Packages.minari.dist
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.openusd
- python311Packages.pettingzoo
- python311Packages.pettingzoo.dist
- python311Packages.pymeshlab (python312Packages.pymeshlab)
- python311Packages.raylib-python-cffi
- python311Packages.raylib-python-cffi.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.glfw
- python312Packages.glfw.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
- python312Packages.openusd
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- sbclPackages.cl-glfw
- sbclPackages.cl-glfw3
- sbclPackages.cl-glfw3-examples
- sbclPackages.kons-9
- scopehal-apps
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
- woomer

---
### `x86_64-darwin`

  :fast_forward: 21 packages marked as broken and skipped:

- blender
- chickenPackages_5.chickenEggs.hypergiant
- esshader
- mujoco
- python311Packages.dm-control
- python311Packages.dm-control.dist
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- tev

  :x: 5 packages failed to build:

- gr-framework
- openusd
- python311Packages.openusd
- python312Packages.openusd
- wlay

  :white_check_mark: 37 packages built:

- chickenPackages_5.chickenEggs.glfw3
- embree
- famistudio
- glfw
- glfw3-minecraft
- hmcl
- imhex
- librealsense-gui
- librealsense-gui.dev
- midivisualizer
- mlx42
- mmlgui
- openmvs
- picocrypt
- python311Packages.glfw
- python311Packages.glfw.dist
- python311Packages.raylib-python-cffi
- python311Packages.raylib-python-cffi.dist
- python312Packages.glfw
- python312Packages.glfw.dist
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- sbclPackages.cl-glfw
- sbclPackages.cl-glfw3
- sbclPackages.cl-glfw3-examples
- sbclPackages.kons-9
- scopehal-apps
- sdrpp
- silice
- snekim
- taisei
- tracy (tracy-x11)
- vk-bootstrap
- vk-bootstrap.dev
- vlang

---
### `aarch64-darwin`

  :fast_forward: 21 packages marked as broken and skipped:

- blender
- chickenPackages_5.chickenEggs.hypergiant
- esshader
- mujoco
- python311Packages.dm-control
- python311Packages.dm-control.dist
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.mujoco
- python312Packages.mujoco.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- tev

  :x: 2 packages failed to build:

- gr-framework
- wlay

  :white_check_mark: 40 packages built:

- chickenPackages_5.chickenEggs.glfw3
- embree
- famistudio
- glfw
- glfw3-minecraft
- hmcl
- imhex
- librealsense-gui
- librealsense-gui.dev
- midivisualizer
- mlx42
- mmlgui
- openmvs
- openusd
- picocrypt
- python311Packages.glfw
- python311Packages.glfw.dist
- python311Packages.openusd
- python311Packages.raylib-python-cffi
- python311Packages.raylib-python-cffi.dist
- python312Packages.glfw
- python312Packages.glfw.dist
- python312Packages.openusd
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- sbclPackages.cl-glfw
- sbclPackages.cl-glfw3
- sbclPackages.cl-glfw3-examples
- sbclPackages.kons-9
- scopehal-apps
- sdrpp
- silice
- snekim
- taisei
- tracy (tracy-x11)
- vk-bootstrap
- vk-bootstrap.dev
- vlang
