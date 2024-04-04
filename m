From: "dkoshkin" <dkoshkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_22: 1.22.1 -> 1.22.2
Date: Thu, 04 Apr 2024 18:09:12 +0000
Message-ID: <301607.rc1552199381@nixpkgs.nixlore.dev>
In-Reply-To: <301607.patch.ede093f51898@nixpkgs.nixlore.dev>
References: <301607@nixpkgs.nixlore.dev> <301607.patch.ede093f51898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301607#discussion_r1552199381
X-GitHub-Login: dkoshkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
> @@ -46,11 +46,11 @@ let
> [...]
>    pname = "go";
> -  version = "1.22.1";
> +  version = "1.22.2";
>  
>    src = fetchurl {
>      url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
> -    hash = "sha256-ecm5HX8QlRWiX8Ps2q0SXWfmvbVPbU2YWA9GeZyuoyE=";
> +    hash = "sha256-N06oKyiexzjpaCZ8rFnH1f8YD5SSJQJUeEsgROkN9ak=";

Generated this with the following where the SHA came from https://go.dev/dl/
```
nix --extra-experimental-features nix-command hash to-sri sha256:374ea82b289ec738e968267cac59c7d5ff180f9492250254784b2044e90df5a9
sha256-N06oKyiexzjpaCZ8rFnH1f8YD5SSJQJUeEsgROkN9ak=
```
