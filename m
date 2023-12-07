From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: Fix MinGW Build
Date: Thu, 07 Dec 2023 19:44:05 +0000
Message-ID: <272684.c1845995245@nixpkgs.nixlore.dev>
In-Reply-To: <272684@nixpkgs.nixlore.dev>
References: <272684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272684#issuecomment-1845995245
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 272684` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.hypergiant
- esshader
- glslviewer
- idrisPackages.glfw
- python310Packages.openusd
- python310Packages.openusd.doc
- python311Packages.openusd
- python311Packages.openusd.doc
- taisei
- tev

  6 packages failed to build:

- embree
- python310Packages.mujoco
- python310Packages.mujoco.dist
- python311Packages.mujoco
- python311Packages.mujoco.dist
- wlay

  21 packages built:

- MIDIVisualizer
- chickenPackages_5.chickenEggs.glfw3
- glfw (glfw3)
- glfw-wayland
- gr-framework
- librealsense-gui
- librealsense-gui.dev
- mlx42
- mmlgui
- openmvs
- python310Packages.glfw
- python310Packages.glfw.dist
- python311Packages.glfw
- python311Packages.glfw.dist
- raylib
- raylib-games
- sdrpp
- tracy
- vk-bootstrap
- vk-bootstrap.dev
- vlang
