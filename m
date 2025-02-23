From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: Fixing compiling on Darwin
Date: Sun, 23 Feb 2025 04:24:36 +0000
Message-ID: <384430.c2676561353@nixpkgs.nixlore.dev>
In-Reply-To: <384430@nixpkgs.nixlore.dev>
References: <384430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384430#issuecomment-2676561353
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384430`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- sumo

  :x: 15 packages failed to build:

- gepetto-viewer (python312Packages.gepetto-viewer)
- gepetto-viewer-corba (python312Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python312Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python312Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python312Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python312Packages.gepetto-viewer.doc)
- python312Packages.gepetto-gui
- python313Packages.gepetto-gui
- python313Packages.gepetto-viewer
- python313Packages.gepetto-viewer-corba
- python313Packages.gepetto-viewer-corba.doc
- python313Packages.gepetto-viewer.bin
- python313Packages.gepetto-viewer.dev
- python313Packages.gepetto-viewer.doc
- saga

  :white_check_mark: 4 packages built:

- grass
- openscenegraph
- osgqt
- pdal

All of the packages that failed to build were already failing. osgqt, pdal, and grass were previously failing on Darwin, but now build.
