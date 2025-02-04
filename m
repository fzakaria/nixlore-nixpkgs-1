From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 19:05:14 +0000
Message-ID: <379376.rc1941749135@nixpkgs.nixlore.dev>
In-Reply-To: <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941749135
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "plakar";
> +  version = "0.4.24-alpha";
> +
> +  src = fetchFromGitHub {
> +    owner = "PlakarKorp";
> +    repo = "plakar";
> +    tag = "v${version}";
> +    hash = "sha256-sAhBKIpPQL4n948ttICTUgvF7QbqqjYh+EdilEfu9XI=";

This hash does not work for me:
```
error: hash mismatch in fixed-output derivation '/nix/store/wgsi3akr4v9hid5dnfvaw804cw67srfd-source.drv':
         specified: sha256-sAhBKIpPQL4n948ttICTUgvF7QbqqjYh+EdilEfu9XI=
            got:    sha256-ztWsQCQyGc07TsPulY8H2grS5gbVZaQrdwHwfTgdOQQ=
error: 1 dependencies of derivation '/nix/store/dk2x9b9gaipp4fvkddabws0jcb0z1mbh-plakar-0.4.24-alpha-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/xgp17kqpwxjblvvjm9sjji83zvgrgw31-plakar-0.4.24-alpha.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ysa4hm32iwibx7gznq958z438hjp6m26-review-shell.drv' failed to build
```
