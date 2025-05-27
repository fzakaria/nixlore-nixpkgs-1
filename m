From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: init at 0-unstable-2025-05-23
Date: Tue, 27 May 2025 00:23:41 +0000
Message-ID: <410902.rc2107942043@nixpkgs.nixlore.dev>
In-Reply-To: <410902.rc2107780762@nixpkgs.nixlore.dev>
References: <410902@nixpkgs.nixlore.dev> <410902.rc2107780762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410902#discussion_r2107942043
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +

I'd prefer to stick with the current formatting unless nixfmt-rfc-style indicates an error.

This test fixture seems has same sepration line: https://github.com/NixOS/nixfmt/tree/89598649a2a04e3c3c48d7d6b83e745a6e0b3e94/test/diff/idioms_pkgs_2
