From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Fri, 16 May 2025 21:39:14 +0000
Message-ID: <403938.rc2093703369@nixpkgs.nixlore.dev>
In-Reply-To: <403938.rc2093627477@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev> <403938.rc2093627477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#discussion_r2093703369
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
> @@ -132,6 +131,7 @@ python3Packages.buildPythonApplication rec {
>        psydvl
>        shamilton
>        Gliczy
> +      XBagon

The commit conventions states: `Create a commit for each logical unit`.
So, in our case, you are updating `bottles` and adding yourself as a maintainer.
Therefore, each of these should be in it's own commit.

This also mean that you should squash https://github.com/NixOS/nixpkgs/pull/403938/commits/e5d0b3efa09c89fa8562a379789474890ca04baa and https://github.com/NixOS/nixpkgs/pull/403938/commits/a6ac3b20fb5eff990320bf153596778be6a78059 together.

I hope this makes more sense!
