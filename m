From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:38:32 +0000
Message-ID: <353157.rc1826599063@nixpkgs.nixlore.dev>
In-Reply-To: <353157.rc1826598407@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.rc1826598407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826599063
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "asmc";
> +  version = "2.36.02";

Maybe this should be versioned like `2.36.02-unstable-2024-10-01` since it is off a commit.

If there was only ever one commit with the version title I could be convinced to leave it but I think it does need to follow this format to denote it's versioned a bit oddly
