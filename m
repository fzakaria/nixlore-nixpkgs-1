From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hydra: 2024-08-20 -> 0-unstable-2024-08-27
Date: Thu, 29 Aug 2024 05:42:09 +0000
Message-ID: <338097.rc1735598200@nixpkgs.nixlore.dev>
In-Reply-To: <338097.rc1735582839@nixpkgs.nixlore.dev>
References: <338097@nixpkgs.nixlore.dev> <338097.rc1735582839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338097#discussion_r1735598200
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -48,6 +47,8 @@
>  }:
>  
>  let
> +  nix = nixVersions.nix_2_22;

Yeah, better to keep that around. Still using `all-packages` seems to be fine according to the docs.

https://github.com/NixOS/nixpkgs/blob/3c7d6a1dbcef3a281b48de2ad62a09dbba708b8a/pkgs/by-name/README.md?plain=1#L68-L69

https://github.com/NixOS/nixpkgs/blob/3c7d6a1dbcef3a281b48de2ad62a09dbba708b8a/pkgs/by-name/README.md?plain=1#L92
