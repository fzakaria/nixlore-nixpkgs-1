From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtwebengine: fix build on darwin
Date: Sat, 20 Jan 2024 18:35:32 +0000
Message-ID: <282071.c1902235172@nixpkgs.nixlore.dev>
In-Reply-To: <282071@nixpkgs.nixlore.dev>
References: <282071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282071#issuecomment-1902235172
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282071` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  31 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- calibre
- cutterPlugins.rz-ghidra
- librealsenseWithCuda
- librealsenseWithCuda.dev
- mnemosyne
- mnemosyne.dist
- python311Packages.numbaWithCuda
- python311Packages.numbaWithCuda.dist
- python311Packages.pycuda
- python311Packages.pycuda.dist
- python311Packages.pynvml
- python311Packages.pynvml.dist
- python311Packages.pyrealsense2WithCuda
- python311Packages.pyrealsense2WithCuda.dev
- python311Packages.theanoWithCuda
- python311Packages.theanoWithCuda.dist
- python312Packages.pycuda
- python312Packages.pycuda.dist
- python312Packages.pynvml
- python312Packages.pynvml.dist
- python312Packages.pyrealsense2WithCuda
- python312Packages.pyrealsense2WithCuda.dev
- truecrack-cuda
- unbook
- xgboostWithCuda
- zapzap
- zapzap.dist

  9 packages failed to build:

- python311Packages.pyqt6-webengine
- python311Packages.pyqt6-webengine.dev
- python311Packages.pyqt6-webengine.dist
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- stellarium
- zeal-qt6

  4 packages built:

- cutter
- qlog
- qt6.qtwebengine (qt6Packages.qtwebengine ,yuzuPackages.qtwebengine)
- qt6.qtwebengine.dev (qt6Packages.qtwebengine.dev ,yuzuPackages.qtwebengine.dev)
