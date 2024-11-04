From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 10:35:27 +0000
Message-ID: <351902.c2454355175@nixpkgs.nixlore.dev>
In-Reply-To: <351902@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#issuecomment-2454355175
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:fast_forward: 1 package marked as broken and skipped:

- blender

:white_check_mark: 6 packages built:

- materialx (python312Packages.materialx)
- nixpkgs-manual
- openusd
- python311Packages.materialx
- python311Packages.openusd
- python312Packages.openusd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

materialx-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘materialx-aarch64-darwin’ attribute.

nixpkgs-manual-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘nixpkgs-manual-aarch64-darwin’ attribute.

openusd-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘openusd-aarch64-darwin’ attribute.

python311Packages.materialx-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘python311Packages.materialx-aarch64-darwin’ attribute.

python311Packages.openusd-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘python311Packages.openusd-aarch64-darwin’ attribute.

python312Packages.openusd-aarch64-darwin:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/sj0krjxk6f39ys1znksm3cxhlk4q1d3j-nixpkgs’ do not contain ‘python312Packages.openusd-aarch64-darwin’ attribute.
