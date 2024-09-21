From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Sat, 21 Sep 2024 11:34:46 +0000
Message-ID: <342521.rc1769541271@nixpkgs.nixlore.dev>
In-Reply-To: <342521.patch.a55948a786d4@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.patch.a55948a786d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1769541271
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,48 +1,63 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  nixosTests,
> +  nextcloud28Packages,
> +  nextcloud29Packages,
> +  nextcloud30Packages,
>  }:

Please split this into another commit. Reviewing a mixture of behavioral and stylistic changes is always annoying.
