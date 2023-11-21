From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pastebinit: change upstream to maintained fork, add tests, and manpage
Date: Tue, 21 Nov 2023 07:52:11 +0000
Message-ID: <268803.rc1400150257@nixpkgs.nixlore.dev>
In-Reply-To: <268803@nixpkgs.nixlore.dev>
References: <268803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268803#discussion_r1400150257
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastebinit/default.nix b/pkgs/tools/misc/pastebinit/default.nix
> @@ -3,47 +3,74 @@
> [...]
> +, wget
> +, cacert
>  }:
> -stdenv.mkDerivation rec {
> -  version = "1.5";
> +stdenv.mkDerivation
> +rec {
> +  version = "1.6.2-1";

I think the `-1` postfix is part of the ubuntu/debian packaging and doesn't need to be in the Nix package
