From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 22:34:13 +0000
Message-ID: <369283.rc1903352316@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903352316
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/typst-packages.nix b/pkgs/top-level/typst-packages.nix
> @@ -0,0 +1,9 @@
> +{ callPackage }:
> +
> +{
> +  polylux = callPackage ../development/typst-packages/polylux.nix { };

Maybe we should sort this alphabetically?
