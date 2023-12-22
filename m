From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:22:55 +0000
Message-ID: <276112.rc1435351916@nixpkgs.nixlore.dev>
In-Reply-To: <276112.patch.1470c52c18d1@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.patch.1470c52c18d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435351916
X-GitHub-Login: eureka-cpu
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

This is still fairly recent. Can we not remove this?
