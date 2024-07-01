From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed: a huge refactor
Date: Mon, 01 Jul 2024 13:17:57 +0000
Message-ID: <323718.rc1661041607@nixpkgs.nixlore.dev>
In-Reply-To: <323718.rc1660513294@nixpkgs.nixlore.dev>
References: <323718@nixpkgs.nixlore.dev> <323718.rc1660513294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323718#discussion_r1661041607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
> @@ -1,9 +1,40 @@
> [...]
> +{
> +  lib,
> +  callPackage,
> +  lzip,
> +  runtimeShellPackage,
> +  stdenv,
> +  # Configurable options
> +  sources ? callPackage ./sources.nix { },

I thought that `edUnstable` was removed.
