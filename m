From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: disable signing on x86_64-darwin
Date: Tue, 23 Jan 2024 17:15:55 +0000
Message-ID: <283114.c1906546922@nixpkgs.nixlore.dev>
In-Reply-To: <283114@nixpkgs.nixlore.dev>
References: <283114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283114#issuecomment-1906546922
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 283114` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  1 package failed to build:

- zeal-qt6

  12 packages built:

- cutter
- python311Packages.pyqt6-webengine
- python311Packages.pyqt6-webengine.dev
- python311Packages.pyqt6-webengine.dist
- qlog
- qt6.qtwebengine (qt6Packages.qtwebengine ,yuzuPackages.qtwebengine)
- qt6.qtwebengine.dev (qt6Packages.qtwebengine.dev ,yuzuPackages.qtwebengine.dev)
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- stellarium
