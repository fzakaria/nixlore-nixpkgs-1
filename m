From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtorrent-rasterbar-2_0_x: fix cross compilation
Date: Tue, 08 Jul 2025 15:59:08 +0000
Message-ID: <423198.c3049498550@nixpkgs.nixlore.dev>
In-Reply-To: <423198@nixpkgs.nixlore.dev>
References: <423198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423198#issuecomment-3049498550
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423198`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16145415779

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- vlc-bittorrent

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- vlc-bittorrent

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 12 packages built:

- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---

Error logs: `x86_64-darwin`

deluged
<pre>adding 'deluge-2.2.0.dist-info/licenses/AUTHORS'
adding 'deluge-2.2.0.dist-info/licenses/LICENSE'
adding 'deluge-2.2.0.dist-info/METADATA'
adding 'deluge-2.2.0.dist-info/WHEEL'
adding 'deluge-2.2.0.dist-info/entry_points.txt'
adding 'deluge-2.2.0.dist-info/top_level.txt'
adding 'deluge-2.2.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Finished executing setuptoolsBuildPhase
buildPhase completed in 40 seconds
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove '/nix/store/dynbvfcs57k442lwpk2i6kikaiiay900-python3.13-deluged-2.2.0/share/icons': No such file or directory
rm: cannot remove '/nix/store/dynbvfcs57k442lwpk2i6kikaiiay900-python3.13-deluged-2.2.0/share/pixmaps': No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- deluged
- deluged.dist

  :white_check_mark: 12 packages built:

- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox

---

Error logs: `aarch64-darwin`

deluged
<pre>adding 'deluge-2.2.0.dist-info/licenses/AUTHORS'
adding 'deluge-2.2.0.dist-info/licenses/LICENSE'
adding 'deluge-2.2.0.dist-info/METADATA'
adding 'deluge-2.2.0.dist-info/WHEEL'
adding 'deluge-2.2.0.dist-info/entry_points.txt'
adding 'deluge-2.2.0.dist-info/top_level.txt'
adding 'deluge-2.2.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Finished executing setuptoolsBuildPhase
buildPhase completed in 1 minutes 23 seconds
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed deluge-2.2.0-py3-none-any.whl
rm: cannot remove '/nix/store/jlhnpg9paw7jn1jam7c4l1clndbl0br8-python3.13-deluged-2.2.0/share/icons': No such file or directory
rm: cannot remove '/nix/store/jlhnpg9paw7jn1jam7c4l1clndbl0br8-python3.13-deluged-2.2.0/share/pixmaps': No such file or directory</pre>
