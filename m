From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mongodb: add support for mongodb-ce package
Date: Wed, 22 Jan 2025 14:23:22 +0000
Message-ID: <375587.rc1925409450@nixpkgs.nixlore.dev>
In-Reply-To: <375587.rc1924377739@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev> <375587.rc1924377739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587#discussion_r1925409450
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
> @@ -12,6 +12,7 @@
>    nix-update,
>    gitMinimal,
>    pup,
> +  nixosTests,

Nonetheless, I migrated the package to use the install version check instead now: 1accb059212ddc4ada4a24d760c2b48c1b7b243a
