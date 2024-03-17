From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-kde: 0.2.4 -> 0.2.6
Date: Sun, 17 Mar 2024 14:58:48 +0000
Message-ID: <296564.rc1527530229@nixpkgs.nixlore.dev>
In-Reply-To: <296564.patch.c4a251356e67@nixpkgs.nixlore.dev>
References: <296564@nixpkgs.nixlore.dev> <296564.patch.c4a251356e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296564#discussion_r1527530229
X-GitHub-Login: pluiedev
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

~~As a fellow Alejandra style enjoyer... please don't make huge diffs like this that are just formatting changes — it would be much more manageable to turn off your formatter and follow the existing style of the file, and so reviewers can focus on the diffs that are actually significant 😅~~

Nevermind, I see this is using nixfmt-rfc-style — but still, the point remains, and I think it's better to wait for a treewide reformat than doing it now
