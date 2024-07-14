From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: init at 1.3.10
Date: Sun, 14 Jul 2024 12:51:52 +0000
Message-ID: <326745.c2227338300@nixpkgs.nixlore.dev>
In-Reply-To: <326745@nixpkgs.nixlore.dev>
References: <326745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326745#issuecomment-2227338300
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 326745` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- openscap

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

openscap:

got build log for '/nix/store/by6qayh6drqwq61al4f6rs95i1va945x-openscap-1.3.10' from 'daemon'
When evaluating attribute ‘openscap’:
warning: build-tools-in-build-inputs
asciidoc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/op/openscap/package.nix:64:3:
```
   |
64 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/op/openscap/package.nix:64:3:
```
   |
64 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
swig is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/op/openscap/package.nix:64:3:
```
   |
64 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/by-name/op/openscap/package.nix:64:3:
```
   |
64 |   buildInputs =
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
