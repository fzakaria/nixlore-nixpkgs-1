From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gscan2pdf: fix build failure, add patches
Date: Thu, 23 Nov 2023 09:42:55 +0000
Message-ID: <268836.rc1403134702@nixpkgs.nixlore.dev>
In-Reply-To: <268836.patch.d54a7a6019d3@nixpkgs.nixlore.dev>
References: <268836@nixpkgs.nixlore.dev> <268836.patch.d54a7a6019d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268836#discussion_r1403134702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -87,7 +94,7 @@ perlPackages.buildPerlPackage rec {
>  
>    nativeCheckInputs = [
>      imagemagick
> -    libtiff
> +    libtiff_4_5 # needs older libtiff version. See commit f57a4b0a for more infos

The reason should be written here. Also using short Shas for long term is not safe.
