From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: fix build
Date: Mon, 19 Aug 2024 12:07:23 +0000
Message-ID: <335788.rc1721686485@nixpkgs.nixlore.dev>
In-Reply-To: <335788.rc1721651100@nixpkgs.nixlore.dev>
References: <335788@nixpkgs.nixlore.dev> <335788.rc1721651100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335788#discussion_r1721686485
X-GitHub-Login: flokli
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

Dropping `strictDeps` happened by accident. I re-introduced it and it still builds.
