From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 12:52:00 +0000
Message-ID: <273740.rc1425312854@nixpkgs.nixlore.dev>
In-Reply-To: <273740.r1779568594@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.r1779568594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425312854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/biber/versions.nix b/pkgs/tools/typesetting/biber/versions.nix
> @@ -0,0 +1,30 @@
> +{ lib, callPackage, fetchFromGitHub, fetchpatch, biber }:
> +
> +{
> +  biber-from-texlive = biber;

I still think this `biberVersions` attribute set generalization is too overwhelming. I do starting to like the `biber-for-tectonic` attribute, as this name could stay in Nixpkgs in the far future as well (vs biber2_17). Could you perhaps at least modify that?
