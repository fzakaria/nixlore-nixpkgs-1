From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Mon, 30 Oct 2023 16:22:45 +0000
Message-ID: <264285.rc1376495814@nixpkgs.nixlore.dev>
In-Reply-To: <264285.rc1375915681@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.rc1375915681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1376495814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

done
