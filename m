From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gentium: 6.200 -> 7.000
Date: Thu, 05 Jun 2025 15:44:20 +0000
Message-ID: <414001.rc2129158563@nixpkgs.nixlore.dev>
In-Reply-To: <414001.patch.c93299fd4476@nixpkgs.nixlore.dev>
References: <414001@nixpkgs.nixlore.dev> <414001.patch.c93299fd4476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414001#discussion_r2129158563
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gentium-plus/package.nix b/pkgs/by-name/ge/gentium-plus/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,
> +}:

And you forgot to delete the `gentium/package.nix` package in this commit.
