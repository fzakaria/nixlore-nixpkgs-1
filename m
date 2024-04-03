From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: unstable-2021-06-13 -> 0-unstable-2023-10-01
Date: Wed, 03 Apr 2024 09:12:26 +0000
Message-ID: <300980.rc1549310596@nixpkgs.nixlore.dev>
In-Reply-To: <300980.patch.f45c76b5c5ea@nixpkgs.nixlore.dev>
References: <300980@nixpkgs.nixlore.dev> <300980.patch.f45c76b5c5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300980#discussion_r1549310596
X-GitHub-Login: wegank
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

```suggestion
  version = "0-unstable-2023-10-01";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
