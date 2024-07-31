From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.http-ece: 1.2.0 -> 1.2.1; modernize
Date: Wed, 31 Jul 2024 16:42:36 +0000
Message-ID: <330771.rc1698812480@nixpkgs.nixlore.dev>
In-Reply-To: <330771.rc1695066422@nixpkgs.nixlore.dev>
References: <330771@nixpkgs.nixlore.dev> <330771.rc1695066422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330771#discussion_r1698812480
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/http-ece/default.nix b/pkgs/development/python-modules/http-ece/default.nix
> @@ -18,25 +19,33 @@ buildPythonPackage rec {
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace-fail '"nose",' "" \
> -      --replace-fail '"coverage",' ""
> -  '';
> +  patches = [
> +    (fetchpatch2 {

PR merged, no need to link here anymore.
