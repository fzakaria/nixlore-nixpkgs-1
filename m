From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Wed, 19 Jun 2024 06:49:11 +0000
Message-ID: <320554.rc1645501022@nixpkgs.nixlore.dev>
In-Reply-To: <320554.rc1644662673@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.rc1644662673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1645501022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -31,17 +31,17 @@ let
> [...]
>      rev = "v${version}";
> -    hash = "sha256-/ZWpPpxnOCLGswrfbEPvfUn1LpdBQeR5LecRAB0PEhI=";
> +    hash = "sha256-BSbvgKiI89B+nxp5McBKTJAwgePt27C1QvSQLhTL7pQ=";
>    };
>  
>    patches = [
> -    ./no-static-lib.patch
> +    ./0001-no-stabic-lib.patch

I dropped the old name, but can we keep the prefix? This is compatible with `git format-patch`, which I used to generate this patch.
