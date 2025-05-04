From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scsh: fix the build against `gcc-14`
Date: Sun, 04 May 2025 09:17:00 +0000
Message-ID: <402657.rc2072565011@nixpkgs.nixlore.dev>
In-Reply-To: <402657.rc2072535957@nixpkgs.nixlore.dev>
References: <402657@nixpkgs.nixlore.dev> <402657.rc2072535957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402657#discussion_r2072565011
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scsh/package.nix b/pkgs/by-name/sc/scsh/package.nix
> @@ -19,6 +20,23 @@ stdenv.mkDerivation {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [

Vendored the patch.
