From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: 3.3.21-unstable-2025-03-04 -> 3.3.24
Date: Wed, 11 Jun 2025 07:30:19 +0000
Message-ID: <415448.rc2139416017@nixpkgs.nixlore.dev>
In-Reply-To: <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
References: <415448@nixpkgs.nixlore.dev> <415448.patch.37b94e7967c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415448#discussion_r2139416017
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
> @@ -11,6 +11,9 @@
>    xorg,
>  
>    nixosTests,
> +
> +  version ? "3.3.24",
> +  hash ? "sha256-BIV5+yLTgVQJtxi/F9FwtZ4pYcE2vGHmEgwigMtqwD8=",

No need to take version or hash as an argument.
