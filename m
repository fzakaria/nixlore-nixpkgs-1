From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Sat, 12 Oct 2024 11:14:25 +0000
Message-ID: <299322.c2408526260@nixpkgs.nixlore.dev>
In-Reply-To: <299322@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#issuecomment-2408526260
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

## `nixpkgs-review` result

:white_check_mark: 4 packages built:

- python311Packages.examples
- python311Packages.examples.dist
- python312Packages.examples
- python312Packages.examples.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python311Packages.examples-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/x49bwnd8arrzr17r04f0aj407cxk8hia-nixpkgs’ do not contain ‘python311Packages.examples-x86_64-linux’ attribute.

python311Packages.examples.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/x49bwnd8arrzr17r04f0aj407cxk8hia-nixpkgs’ do not contain ‘python311Packages.examples.dist-x86_64-linux’ attribute.

python312Packages.examples-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/x49bwnd8arrzr17r04f0aj407cxk8hia-nixpkgs’ do not contain ‘python312Packages.examples-x86_64-linux’ attribute.

python312Packages.examples.dist-x86_64-linux:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

error: AttrPathNotFound
Packages in ‘/nix/store/x49bwnd8arrzr17r04f0aj407cxk8hia-nixpkgs’ do not contain ‘python312Packages.examples.dist-x86_64-linux’ attribute.
