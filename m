From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Wed, 04 Sep 2024 18:56:55 +0000
Message-ID: <263120.r2280935810@nixpkgs.nixlore.dev>
In-Reply-To: <263120@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#pullrequestreview-2280935810
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One change requested: `spnavcfg` ought to contain the details of which version of qt it depends on, not `all-packages.nix`.

I'm going to merge once that's resolved.

The change to `fetchGitHub`, which is what got me added to this PR, looks great. Thanks.

The three packages that fail to build also fail to build on master.

Result of `nixpkgs-review pr 263120` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  3 packages failed to build:

- horizon-eda
- super-slicer
- super-slicer.debug

  27 packages built:

- blender
- blender-hip
- blendfarm
- cameractrls
- cameractrls-gtk3
- cameractrls-gtk4
- disko
- dune3d
- freecad
- freecad-wayland
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- libspnav
- openscad
- openscad-unstable
- snis
- solvespace
- spacenav-cube-example
- spacenavd
- spnavcfg
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer-latest
- super-slicer-latest.debug
- vimPlugins.openscad-nvim
