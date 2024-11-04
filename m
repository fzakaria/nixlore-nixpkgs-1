From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 10:35:15 +0000
Message-ID: <351902.c2454354788@nixpkgs.nixlore.dev>
In-Reply-To: <351902@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#issuecomment-2454354788
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:fast_forward: 1 package blacklisted:

- nixos-install-tools

:white_check_mark: 9 packages built:

- blender
- blender-hip
- blendfarm
- materialx (python312Packages.materialx)
- nixpkgs-manual
- openusd
- python311Packages.materialx
- python311Packages.openusd
- python312Packages.openusd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

blender-hip-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘blender-hip-x86_64-linux’ attribute.

blender-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘blender-x86_64-linux’ attribute.

blendfarm-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘blendfarm-x86_64-linux’ attribute.

materialx-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘materialx-x86_64-linux’ attribute.

nixpkgs-manual-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘nixpkgs-manual-x86_64-linux’ attribute.

openusd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘openusd-x86_64-linux’ attribute.

python311Packages.materialx-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘python311Packages.materialx-x86_64-linux’ attribute.

python311Packages.openusd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘python311Packages.openusd-x86_64-linux’ attribute.

python312Packages.openusd-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/1j71lcyxcsn2pj4ajw7rskj15pa775vy-nixpkgs’ do not contain ‘python312Packages.openusd-x86_64-linux’ attribute.
