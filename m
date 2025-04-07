From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gnucash: Build from existing gnucash package
Date: Mon, 07 Apr 2025 19:52:32 +0000
Message-ID: <387100.rc2031916858@nixpkgs.nixlore.dev>
In-Reply-To: <387100.rc2031592400@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev> <387100.rc2031592400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100#discussion_r2031916858
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -107,6 +130,7 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>    enableParallelChecking = true;
> +  enableParallelBuilding = true;

Ok!
