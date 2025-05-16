From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Fri, 16 May 2025 20:16:05 +0000
Message-ID: <403938.rc2093627477@nixpkgs.nixlore.dev>
In-Reply-To: <403938.patch.2a7622d9f8e9@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev> <403938.patch.2a7622d9f8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#discussion_r2093627477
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

This should be done in a separate commit, see: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.
