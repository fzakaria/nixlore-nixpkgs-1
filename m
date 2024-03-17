From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 15:30:17 +0000
Message-ID: <296564.rc1527536242@nixpkgs.nixlore.dev>
In-Reply-To: <296564.rc1527530229@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev> <296564.rc1527530229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#discussion_r1527536242
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
> @@ -1,62 +1,89 @@
> [...]
> -, stdenvNoCC
> -, fetchFromGitHub
> -, fetchpatch
> -, flavour ? [ "frappe" ]
> -, accents ? [ "blue" ]
> -, winDecStyles ? [ "modern" ]
> +{
> +  lib,

This was me being lazy. I do use Alejandra ;) and I couldn't be bothered to un-format it after saving so I just piped it through nixfmt-rfc-style as a kinda "at least it's formatted against an rfc". But point taken
