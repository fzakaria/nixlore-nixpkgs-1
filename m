From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mandown: 1.10.1 -> 1.11.1
Date: Mon, 13 Jan 2025 14:37:45 +0000
Message-ID: <371362.rc1913294665@nixpkgs.nixlore.dev>
In-Reply-To: <371362.patch.c59e3ea1085b@nixpkgs.nixlore.dev>
References: <371362@nixpkgs.nixlore.dev> <371362.patch.c59e3ea1085b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371362#discussion_r1913294665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
> @@ -14,34 +13,23 @@
> [...]
> -    (fetchpatch2 {
> -      name = "comicon-version-bump.patch";
> -      url = "https://github.com/potatoeggy/comicon/commit/d698f0f03b1a391f988176885686e9fca135676e.diff";
> -      hash = "sha256-ZHltw4OSYuHF8mH0kBZDsuozPy08Bm7nme+XSwfGNn8=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [

```suggestion
  build-system = [
```

and `dependencies` as well, for both package, please.
