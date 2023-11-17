From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-2_0_x: drop stdenv override
Date: Fri, 17 Nov 2023 01:09:15 +0000
Message-ID: <267967.c1815576664@nixpkgs.nixlore.dev>
In-Reply-To: <267967@nixpkgs.nixlore.dev>
References: <267967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267967#issuecomment-1815576664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267967` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- deluged
- deluged.dist

  10 packages built:

- btfs
- deluge (deluge-2_x ,deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python ,python311Packages.libtorrent-rasterbar ,python311Packages.libtorrent-rasterbar.dev ,python311Packages.libtorrent-rasterbar.python)
- python310Packages.libtorrent-rasterbar (python310Packages.libtorrent-rasterbar.dev ,python310Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-nox
- qbittorrent-qt5
