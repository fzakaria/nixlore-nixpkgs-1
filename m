From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gscan2pdf: fix build failure, add patches
Date: Thu, 23 Nov 2023 09:42:28 +0000
Message-ID: <268836.rc1403134219@nixpkgs.nixlore.dev>
In-Reply-To: <268836.patch.d54a7a6019d3@nixpkgs.nixlore.dev>
References: <268836@nixpkgs.nixlore.dev> <268836.patch.d54a7a6019d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268836#discussion_r1403134219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -17,6 +17,13 @@ perlPackages.buildPerlPackage rec {
>      hash = "sha256-NGz6DUa7TdChpgwmD9pcGdvYr3R+Ft3jPPSJpybCW4Q=";
>    };
>  
> +    patches = [
> +    # fixes warnings during tests. See https://sourceforge.net/p/gscan2pdf/bugs/421

This patch is rather large and only fixes warnings. Do we really need it?
