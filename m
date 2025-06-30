From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Mon, 30 Jun 2025 03:26:50 +0000
Message-ID: <421159.rc2174139953@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2174139953
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  fmt,
> +  catch2,
> +  cxxopts,
> +
> +  gnumake,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

Why not buildGoModule?
