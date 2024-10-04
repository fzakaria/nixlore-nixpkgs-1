From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Fri, 04 Oct 2024 11:48:09 +0000
Message-ID: <345703.rc1787597311@nixpkgs.nixlore.dev>
In-Reply-To: <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1787597311
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  lace,
> +  boost,
> +  build-extra-tools ? false,
> +  doCheck ? false,

Why are they `false` by default?
