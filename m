From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "castxml: fix build on darwin"
Date: Mon, 14 Oct 2024 22:08:22 +0000
Message-ID: <348630.c2412417509@nixpkgs.nixlore.dev>
In-Reply-To: <348630@nixpkgs.nixlore.dev>
References: <348630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348630#issuecomment-2412417509
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348630`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- ns-3

  :x: 3 packages failed to build:

- gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev

  :white_check_mark: 5 packages built:

- castxml
- python311Packages.pygccxml
- python311Packages.pygccxml.dist
- python312Packages.pygccxml
- python312Packages.pygccxml.dist

packages that failed to build are broken on master:
- gnuradio: https://hydra.nixos.org/build/274975002
- gnuradioPackages.osmosdr: https://hydra.nixos.org/build/274928067
