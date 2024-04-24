From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME 46 fixes
Date: Wed, 24 Apr 2024 10:16:46 +0000
Message-ID: <306469.rc1577648364@nixpkgs.nixlore.dev>
In-Reply-To: <306469.rc1577533015@nixpkgs.nixlore.dev>
References: <306469@nixpkgs.nixlore.dev> <306469.rc1577533015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306469#discussion_r1577648364
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gpaste/default.nix b/pkgs/desktops/gnome/misc/gpaste/default.nix
> @@ -17,15 +17,13 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "Keruspe";
> -    repo = "GPaste";
> -    rev = "v${version}";
> -    sha256 = "sha256-MpoeLXGdLfas/E3x5ojJW5Dd3H8XZORtFaBHgRGJXxg=";
> +  src = fetchurl {
> +    url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";

It always promoted tarballs hosted on the author’s website. We just ignored them.

There is an issue requesting for the tag: https://github.com/Keruspe/GPaste/issues/443
