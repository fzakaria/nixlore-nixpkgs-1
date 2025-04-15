From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Tue, 15 Apr 2025 10:39:07 +0000
Message-ID: <398018.rc2044227471@nixpkgs.nixlore.dev>
In-Reply-To: <398018.patch.acac22aafcfb@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.patch.acac22aafcfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2044227471
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -2,9 +2,8 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  buildPackages,
> +  fetchurl,

This doesn't seem to be used.
