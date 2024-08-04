From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20240422 -> 20240728
Date: Sun, 04 Aug 2024 17:48:47 +0000
Message-ID: <332084.rc1703321485@nixpkgs.nixlore.dev>
In-Reply-To: <332084.rc1703209576@nixpkgs.nixlore.dev>
References: <332084@nixpkgs.nixlore.dev> <332084.rc1703209576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332084#discussion_r1703321485
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -1,28 +1,19 @@
> -{ lib
> -, stdenv
> -, fetchFromGitHub
> -, bison
> -, buildPackages
> -, installShellFiles
> -}:
> +{ lib, stdenv, fetchFromGitHub, bison, buildPackages, installShellFiles }:

🤦 I was running `nix run nixpkgs#nixfmt` thinking this was already using the new RFC style…
