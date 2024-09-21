From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugin-pijul: init at 0.1.4
Date: Sat, 21 Sep 2024 06:40:03 +0000
Message-ID: <298698.rc1769492365@nixpkgs.nixlore.dev>
In-Reply-To: <298698.rc1768192599@nixpkgs.nixlore.dev>
References: <298698@nixpkgs.nixlore.dev> <298698.rc1768192599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298698#discussion_r1769492365
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchzip,
> +  cmake,
> +  pkg-config,
> +  boost,
> +  howard-hinnant-date,
> +  nix,

That build log seems darwin specific, I think. Which is weird because I'm using this on my ARM Mac. I'll take a look at both once I'm home from vacation.
