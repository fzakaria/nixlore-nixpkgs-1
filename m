From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyq: 9.1.0 -> 10.0.0; refactor
Date: Fri, 18 Apr 2025 19:31:08 +0000
Message-ID: <398926.rc2051037402@nixpkgs.nixlore.dev>
In-Reply-To: <398926.rc2050937201@nixpkgs.nixlore.dev>
References: <398926@nixpkgs.nixlore.dev> <398926.rc2050937201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398926#discussion_r2051037402
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
> @@ -12,26 +13,28 @@
> [...]
>    wayland,
> +  pkg-config,
>    wrapQtAppsHook,
>    kdePackages,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (rec {

Nope, I just forgot to remove the (, I'll remove them with the next update.
