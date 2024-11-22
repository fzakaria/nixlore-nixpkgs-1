From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homer: init 24.11.4
Date: Fri, 22 Nov 2024 00:33:12 +0000
Message-ID: <354293.rc1853119957@nixpkgs.nixlore.dev>
In-Reply-To: <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
References: <354293@nixpkgs.nixlore.dev> <354293.patch.988b26f3eef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354293#discussion_r1853119957
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  pnpm,
> +  nodejs,
> +  pkgs,

You shouldn't do the include the whole `pkgs` here but only the ones you need.
