From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotlsaflare: init at 2.7.2
Date: Mon, 07 Jul 2025 17:03:31 +0000
Message-ID: <389882.rc2190648247@nixpkgs.nixlore.dev>
In-Reply-To: <389882.rc2183902698@nixpkgs.nixlore.dev>
References: <389882@nixpkgs.nixlore.dev> <389882.rc2183902698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389882#discussion_r2190648247
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotlsaflare/package.nix b/pkgs/by-name/go/gotlsaflare/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

Happy to finally see this supported by `buildGoModule`.
