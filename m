From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 16:00:32 +0000
Message-ID: <423837.rc2203435789@nixpkgs.nixlore.dev>
In-Reply-To: <423837.rc2203434411@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev> <423837.rc2203434411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#discussion_r2203435789
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/molden/package.nix b/pkgs/by-name/mo/molden/package.nix
> @@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www3.cmbi.umcn.nl/molden/";
>      license = {
>        fullName = "Free for academic/non-profit use";
> -      url = "http://www3.cmbi.umcn.nl/molden/CopyRight.html";
> +      url = "https://www3.cmbi.umcn.nl/molden/CopyRight.html";

Just fix it now, no need to delay it.
