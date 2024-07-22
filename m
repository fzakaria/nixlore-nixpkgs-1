From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maxima: 5.46.0 -> 5.47.0, add patch for CVE-2024-34490
Date: Mon, 22 Jul 2024 06:18:40 +0000
Message-ID: <329007.rc1686019365@nixpkgs.nixlore.dev>
In-Reply-To: <329007.patch.08215d1b8886@nixpkgs.nixlore.dev>
References: <329007@nixpkgs.nixlore.dev> <329007.patch.08215d1b8886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329007#discussion_r1686019365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -93,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>    #
>    # These failures don't look serious. It would be nice to fix them, but I
>    # don't know how and probably won't have the time to find out.
> -  doCheck = false;    # try to re-enable after next version update
> +  doCheck = true;    # try to re-enable after next version update

Is this why this is a draft? 1 out of 1 tests failed so it seems according to the build log...
