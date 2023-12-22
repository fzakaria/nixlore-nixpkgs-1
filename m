From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:50:33 +0000
Message-ID: <276112.rc1435360485@nixpkgs.nixlore.dev>
In-Reply-To: <276112.rc1435351916@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.rc1435351916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435360485
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -42,18 +42,6 @@ let
> [...]
> -        services.nextcloud.package = pkgs.nextcloud26;
> -
> -    in your NixOS config.
> -
> -    WARNING: if you were on Nextcloud 24 you have to upgrade to Nextcloud 25
> -    first on 23.05 because Nextcloud doesn't support upgrades across multiple major versions!
> -  '';
> -

Ah just saw https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435352321 haha
