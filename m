From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Thu, 25 Jul 2024 18:47:21 +0000
Message-ID: <274161.c2251181787@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2251181787
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 274161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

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
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  5 packages failed to build:

- rocmPackages.miopen (rocmPackages.miopen-hip ,rocmPackages_6.miopen ,rocmPackages_6.miopen-hip)
- rocmPackages_5.migraphx
- rocmPackages_5.miopen (rocmPackages_5.miopen-hip)
- rocmPackages_5.miopen-opencl
- zluda

  16 packages built:

- gnu-pw-mgr
- gnulib
- idutils
- lbzip2
- lua51Packages.lrexlib-gnu
- luaPackages.lrexlib-gnu (lua52Packages.lrexlib-gnu)
- lua53Packages.lrexlib-gnu
- lua54Packages.lrexlib-gnu
- luajitPackages.lrexlib-gnu
- python311Packages.condaInstallHook
- python312Packages.condaInstallHook
- surf-display
- wget2
- wget2.dev
- wget2.lib
- xprintidle-ng
