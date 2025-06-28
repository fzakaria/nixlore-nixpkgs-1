From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Sat, 28 Jun 2025 04:45:05 +0000
Message-ID: <415265.rc2173121770@nixpkgs.nixlore.dev>
In-Reply-To: <415265.patch.8fabbe90e079@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev> <415265.patch.8fabbe90e079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#discussion_r2173121770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  perl,
> +  writableTmpDirAsHomeHook,

`writableTmpDirAsHomeHook` is unused. `perl` will be unused.
