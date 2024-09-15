From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.txtorcon: 23.11.0 -> 24.8.0
Date: Sun, 15 Sep 2024 07:33:22 +0000
Message-ID: <336229.c2351437288@nixpkgs.nixlore.dev>
In-Reply-To: <336229@nixpkgs.nixlore.dev>
References: <336229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336229#issuecomment-2351437288
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336229` at 60bb2537 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- gnome-keysign
- magic-wormhole (python312Packages.magic-wormhole)
- python311Packages.foolscap
- python311Packages.magic-wormhole
- python311Packages.txtorcon <https://gist.github.com/natsukium/b6510fa8077dbfa19842dba312e3b2cb>
- python312Packages.foolscap
- python312Packages.txtorcon <https://gist.github.com/natsukium/ef29c35cb0894231683b7de8561130dd>
- tahoe-lafs
- tahoe-lafs.doc
- tahoe-lafs.info

--------

Result of `nixpkgs-review pr 336229` at 3134d8e0 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.foolscap <https://gist.github.com/natsukium/efacd28eb81c37a289ea039af0cc535c>
- python312Packages.foolscap <https://gist.github.com/natsukium/a4591e63267807cd4e29ade5d78fc823>

  4 packages built successfully:

- magic-wormhole (python312Packages.magic-wormhole)
- python311Packages.magic-wormhole
- python311Packages.txtorcon
- python312Packages.txtorcon

--------

Result of `nixpkgs-review pr 336229` at 3134d8e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- tahoe-lafs <https://gist.github.com/natsukium/321b8f95b611e80083ada6de10a43b2d>
- tahoe-lafs.doc <https://gist.github.com/natsukium/5198552008c8ea9f3191b87d05439bf8>
- tahoe-lafs.info <https://gist.github.com/natsukium/79ed8292cd4272538c39ecf843569bed>

  7 packages built successfully:

- gnome-keysign
- magic-wormhole (python312Packages.magic-wormhole)
- python311Packages.foolscap
- python311Packages.magic-wormhole
- python311Packages.txtorcon
- python312Packages.foolscap
- python312Packages.txtorcon
