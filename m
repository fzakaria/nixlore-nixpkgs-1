From: "ctron" <ctron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-ng: 0.17.10 -> 0.17.11
Date: Wed, 15 Nov 2023 12:18:38 +0000
Message-ID: <267586.c1812438902@nixpkgs.nixlore.dev>
In-Reply-To: <267586@nixpkgs.nixlore.dev>
References: <267586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267586#issuecomment-1812438902
X-GitHub-Login: ctron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on darwin
> 
> ```
> To use vendored sources, add this to your .cargo/config.toml for this project:
> 
> installing
> post-installation fixup
> checking for references to /private/tmp/nix-build-trunk-ng-0.17.11-vendor.tar.gz.drv-0/ in /nix/store/aypjhk6d0s607b62m09s5cgl5lhjm4ll-trunk-ng-0.17.11-vendor.tar.gz...
> patching script interpreter paths in /nix/store/aypjhk6d0s607b62m09s5cgl5lhjm4ll-trunk-ng-0.17.11-vendor.tar.gz
> error: hash mismatch in fixed-output derivation '/nix/store/8a6zvjqqgsz9bhln5qnh170n2yrx0vbh-trunk-ng-0.17.11-vendor.tar.gz.drv':
>          specified: sha256-O3e8v0r76VeMYODah2RYTmwr9WNAX+HPhYVmDuP2gfg=
>             got:    sha256-SkcoICqTk9QndveCouE29OMD89swiw6JmByb9Lc0KzM=
> error: 1 dependencies of derivation '/nix/store/ps4bsf7qbw313f9g5wnccv784xai4bzr-trunk-ng-0.17.11.drv' failed to build
> ```

I am not sure I understand what this means.
