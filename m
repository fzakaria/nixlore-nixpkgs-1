From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: fix build
Date: Mon, 19 Aug 2024 11:34:45 +0000
Message-ID: <335788.rc1721651100@nixpkgs.nixlore.dev>
In-Reply-To: <335788.patch.6b25e1888763@nixpkgs.nixlore.dev>
References: <335788@nixpkgs.nixlore.dev> <335788.patch.6b25e1888763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335788#discussion_r1721651100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
> @@ -51,10 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
>      udev
>      wayland
>      wayland-protocols
> +    wayland-scanner
>    ];
>  
> -  strictDeps = true;

Why drop that? Would a move of wayland-scanner to nativeBuildInputs be enough?
