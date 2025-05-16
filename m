From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Fri, 16 May 2025 20:19:15 +0000
Message-ID: <403938.rc2093630631@nixpkgs.nixlore.dev>
In-Reply-To: <403938.rc2093627477@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev> <403938.rc2093627477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#discussion_r2093630631
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
> @@ -132,6 +131,7 @@ python3Packages.buildPythonApplication rec {
>        psydvl
>        shamilton
>        Gliczy
> +      XBagon

Thanks for the reminder, all that squashing and adding new packages made me think I need to always put everything in one commit, but this makes sense!

Edit: I think I actually misunderstood it when reading it before, I thought it only meant when adding yourself to the `maintainers-list.nix`.
