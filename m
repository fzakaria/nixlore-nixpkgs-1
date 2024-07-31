From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidjson: 1.1.0 -> unstable-2024-04-09, rapidjson-unstable: drop
Date: Wed, 31 Jul 2024 10:16:57 +0000
Message-ID: <330698.rc1698268484@nixpkgs.nixlore.dev>
In-Reply-To: <330698.patch.11ff4aefaeb5@nixpkgs.nixlore.dev>
References: <330698@nixpkgs.nixlore.dev> <330698.patch.11ff4aefaeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330698#discussion_r1698268484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -1,65 +1,79 @@
> [...]
>  , valgrind
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "rapidjson";
> -  version = "1.1.0";
> +  version = "unstable-2024-04-09";

```suggestion
  version = "1.1.0-unstable-2024-04-09";
```
is the new convention.
