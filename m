From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 06:22:14 +0000
Message-ID: <311836.rc1601008253@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1600968024@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1600968024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601008253
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/include/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildPackages,
> +}:
> +mkDerivation {
> +  path = "include";
> +
> +  extraPaths = [
> +    "lib"
> +    "sys"

It is limited to subdirs, though many of them, now.
