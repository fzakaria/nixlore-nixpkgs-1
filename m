From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: init at 45.0-unstable-2024-03-27
Date: Mon, 01 Apr 2024 21:08:10 +0000
Message-ID: <299579.rc1546848392@nixpkgs.nixlore.dev>
In-Reply-To: <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
References: <299579@nixpkgs.nixlore.dev> <299579.patch.cbb8a7c89b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299579#discussion_r1546848392
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +, withLibsecret ? true
> +, libadwaita
> +, exempi
> +, cargo
> +, rustPlatform
> +}:
> +
> +stdenv.mkDerivation rec {

I believe `finalAttrs` would be preferred: 
https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#fixed-point-arguments-of-mkderivation-mkderivation-recursive-attributes
