From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchWithRocm: fix build
Date: Tue, 26 Mar 2024 17:30:53 +0000
Message-ID: <298609.c2021059715@nixpkgs.nixlore.dev>
In-Reply-To: <298609@nixpkgs.nixlore.dev>
References: <298609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298609#issuecomment-2021059715
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 298609` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip

  3 packages failed to build:

- rocmPackages_5.mivisionx (rocmPackages_5.mivisionx-hip)
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-opencl

  10 packages built:

- python311Packages.torchWithRocm
- python311Packages.torchWithRocm.cxxdev
- python311Packages.torchWithRocm.dev
- python311Packages.torchWithRocm.dist
- python311Packages.torchWithRocm.lib
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib

`rocmPackages_5.mivisionx`needs a  fix for its version of `libjpeg_turbo`, which I plan to open another PR for.
