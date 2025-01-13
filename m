From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 13 Jan 2025 12:38:28 +0000
Message-ID: <369283.rc1913129245@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912529484@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912529484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1913129245
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  pkgs,
> +  stdenvNoCC,
> +}:
> +{
> +  buildInputs ? [ ],
> +  typstDeps ? [ ],

I'd love to have that specific snippet simplified for ease of maintenance, but this isn't a blocker.
