From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librealsense: 2.45.0 -> 2.54.2
Date: Tue, 12 Dec 2023 08:11:14 +0000
Message-ID: <273539.r1776873155@nixpkgs.nixlore.dev>
In-Reply-To: <273539@nixpkgs.nixlore.dev>
References: <273539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273539#pullrequestreview-1776873155
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273539` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- librealsense-gui
- librealsense-gui.dev

  12 packages built:

- librealsense (librealsenseWithoutCuda)
- librealsense.dev (librealsenseWithoutCuda.dev)
- librealsenseWithCuda
- librealsenseWithCuda.dev
- python310Packages.pyrealsense2 (python310Packages.pyrealsense2WithoutCuda)
- python310Packages.pyrealsense2.dev (python310Packages.pyrealsense2WithoutCuda.dev)
- python310Packages.pyrealsense2WithCuda
- python310Packages.pyrealsense2WithCuda.dev
- python311Packages.pyrealsense2 (python311Packages.pyrealsense2WithoutCuda)
- python311Packages.pyrealsense2.dev (python311Packages.pyrealsense2WithoutCuda.dev)
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
```
librealsense-gui> CMake Error at tools/realsense-viewer/cmake_install.cmake:82 (file):
librealsense-gui>   file INSTALL cannot make directory
librealsense-gui>   "/homeless-shelter/Documents/librealsense2/presets": No such file or
librealsense-gui>   directory.
librealsense-gui> Call Stack (most recent call first):
librealsense-gui>   tools/cmake_install.cmake:55 (include)
librealsense-gui>   cmake_install.cmake:192 (include)
```
