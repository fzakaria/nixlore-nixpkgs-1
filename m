From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxSVG: move to pkgs/by-name, use new apple sdk pattern
Date: Mon, 06 Jan 2025 02:14:24 +0000
Message-ID: <370933.rc1903472424@nixpkgs.nixlore.dev>
In-Reply-To: <370933.patch.8870a8b22ae5@nixpkgs.nixlore.dev>
References: <370933@nixpkgs.nixlore.dev> <370933.patch.8870a8b22ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370933#discussion_r1903472424
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxSVG/package.nix b/pkgs/by-name/wx/wxSVG/package.nix
> @@ -8,15 +8,11 @@
> [...]
> -  darwin,
> +  wxGTK32,
>  }:
>  
> -let
> -  inherit (darwin.apple_sdk.frameworks) Cocoa;
> -in
>  stdenv.mkDerivation rec {

finalAttrs
