From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lazpaint: 7.2.2-unstable-2024-01-20 -> 7.2.2-unstable-2024-01-23; switch to qt5
Date: Mon, 21 Oct 2024 12:58:56 +0000
Message-ID: <350204.rc1808769571@nixpkgs.nixlore.dev>
In-Reply-To: <350204.rc1808762168@nixpkgs.nixlore.dev>
References: <350204@nixpkgs.nixlore.dev> <350204.rc1808762168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350204#discussion_r1808769571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazpaint/package.nix b/pkgs/by-name/la/lazpaint/package.nix
> @@ -16,52 +24,67 @@ let
>      rev = "v8.0";
>      hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
>    };
> -in stdenv.mkDerivation rec {
> +in
> +stdenv.mkDerivation rec {

That rec keyword is unused. I forgot it.
