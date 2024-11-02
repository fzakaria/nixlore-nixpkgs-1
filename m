From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vips: 8.15.3 -> 8.15.5
Date: Sat, 02 Nov 2024 13:36:14 +0000
Message-ID: <351503.r2411252580@nixpkgs.nixlore.dev>
In-Reply-To: <351503@nixpkgs.nixlore.dev>
References: <351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351503#pullrequestreview-2411252580
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failures are due to `prisma-engines` and `jellyfin-ffmpeg`  being broken on master.

--
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351503`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- btc-rpc-explorer

  :x: 2 packages failed to build:

- immich
- pingvin-share.backend

  :white_check_mark: 47 packages built:

- chatd
- faircamp
- gancio
- haskellPackages.gi-vips
- haskellPackages.gi-vips.doc
- imaginary
- imgproxy
- joplin
- lemmy-ui
- mastodon
- nip2
- photoprism
- pingvin-share.frontend
- pleroma
- previewqt
- psitransfer
- python311Packages.pyvips
- python311Packages.pyvips.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.scooby
- python311Packages.scooby.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python312Packages.pyvips
- python312Packages.pyvips.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scooby
- python312Packages.scooby.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- qq
- rubyPackages.ruby-vips (rubyPackages_3_3.ruby-vips)
- rubyPackages_3_1.ruby-vips
- rubyPackages_3_2.ruby-vips
- rubyPackages_3_4.ruby-vips
- snapweb
- ueberzugpp
- vips
- vips.bin
- vips.dev
- vips.devdoc
- vips.man
- vipsdisp
- waveterm
- ytfzf

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
