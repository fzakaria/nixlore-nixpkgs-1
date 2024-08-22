From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra: 2024-08-20 -> 2024-08-21; nixos/hydra: use configured compression in hydra-compress-logs service
Date: Thu, 22 Aug 2024 13:32:53 +0000
Message-ID: <333212.rc1727069776@nixpkgs.nixlore.dev>
In-Reply-To: <333212.patch.ad651a46bb00@nixpkgs.nixlore.dev>
References: <333212@nixpkgs.nixlore.dev> <333212.patch.ad651a46bb00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333212#discussion_r1727069776
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -646,7 +646,8 @@ mapAliases ({
>    hip-nvidia = throw "'hip-nvidia' has been removed in favor of 'rocmPackages.clr'"; # Added 2023-10-08
>    hll2390dw-cups = throw "The hll2390dw-cups package was dropped since it was unmaintained."; # Added 2024-06-21
>    ht-rust = xh; # Added 2021-02-13
> -  hydra-unstable = hydra_unstable; # added 2022-05-10
> +  hydra_unstable = hydra; # Added 2024-08-22
> +  hydra-unstable = hydra; # Added 2022-05-10

Let's get rid of this one or make it a throw
