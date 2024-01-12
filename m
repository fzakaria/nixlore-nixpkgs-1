From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pegasus: update unstable-2023-05-22 -> unstable-2023-12-05
Date: Fri, 12 Jan 2024 23:01:53 +0000
Message-ID: <277929.rc1450999495@nixpkgs.nixlore.dev>
In-Reply-To: <277929.patch.c36ba0e44954@nixpkgs.nixlore.dev>
References: <277929@nixpkgs.nixlore.dev> <277929.patch.c36ba0e44954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277929#discussion_r1450999495
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -2,41 +2,37 @@
> [...]
> -, wrapQtAppsHook
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "pegasus-frontend";
> -  version = "unstable-2023-05-22";
> +  version = "unstable-2023-12-05";

```suggestion
  version = "0-unstable-2023-12-05";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
