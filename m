From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kittycad-kcl-lsp: init at 0.1.61
Date: Wed, 13 Nov 2024 13:52:20 +0000
Message-ID: <355668.rc1840320017@nixpkgs.nixlore.dev>
In-Reply-To: <355668@nixpkgs.nixlore.dev>
References: <355668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355668#discussion_r1840320017
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "kcl-language-server";

There is a name clash with [KCL language](https://www.kcl-lang.io/).

I suggest you name it `kittycad-kcl-lsp` for package top-level name.
