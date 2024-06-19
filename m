From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Wed, 19 Jun 2024 13:59:55 +0000
Message-ID: <320554.rc1646263856@nixpkgs.nixlore.dev>
In-Reply-To: <320554.rc1644662673@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.rc1644662673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1646263856
X-GitHub-Login: emilylange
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

I don't think we have policy for how to name patches.
Feel free to keep the prefix.

What made me comment was the fact that the old patch hasn't been deleted and that could have been prevented.

But you fixed that now, thanks. Fine with me.
