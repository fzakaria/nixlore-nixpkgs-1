From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 18:05:27 +0000
Message-ID: <351790.rc1826611920@nixpkgs.nixlore.dev>
In-Reply-To: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1826611920
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -354,7 +358,22 @@ in lib.recursiveUpdate orig rec {
> [...]
> +  # tlpdb lists license as "eupl", and CTAN clarifies https://new.ctan.org/pkg/hershey-mp
> +  hershey-mp.license = [ "eupl12" ];
> +  minim.license = [ "eupl12" ];
> +  minim-hatching.license = [ "eupl12" ];
> +  minim-math.license = [ "eupl12" ];
> +  minim-mp.license = [ "eupl12" ];
> +  minim-pdf.license = [ "eupl12" ];
> +  minim-xmp.license = [ "eupl12" ];

We should fix this in tl2nix.sed (can be done later without rebuild).
