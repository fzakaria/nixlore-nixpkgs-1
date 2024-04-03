From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: unstable-2021-06-13 -> 0-unstable-2023-10-01
Date: Wed, 03 Apr 2024 09:51:26 +0000
Message-ID: <300980.rc1549383112@nixpkgs.nixlore.dev>
In-Reply-To: <300980.rc1549310596@nixpkgs.nixlore.dev>
References: <300980@nixpkgs.nixlore.dev> <300980.rc1549310596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300980#discussion_r1549383112
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -1,40 +1,29 @@
> [...]
>  , nasm
>  , enableShared ? !stdenv.hostPlatform.isStatic
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "x264";
> -  version = "unstable-2021-06-13";
> +  version = "unstable-2023-10-01";

Maybe like this?
```patch
+version = "0.164-unstable-2023-10-01"; # 164 is ABI version
```
