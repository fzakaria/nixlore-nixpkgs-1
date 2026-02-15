From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Sun, 15 Feb 2026 14:54:58 +0000
Message-ID: <423507.rc2809479082@nixpkgs.nixlore.dev>
In-Reply-To: <423507.rc2809413370@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.rc2809413370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2809479082
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  libpcap,
> +}:
> +
> +buildGoModule rec {

Haha as always. I often begin my package definitions with [Nix Init](https://github.com/nix-community/nix-init). Seems to still be the default behavior there
