From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Fri, 22 Dec 2023 21:24:11 +0000
Message-ID: <276112.rc1435352321@nixpkgs.nixlore.dev>
In-Reply-To: <276112.patch.14b118856b8a@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.patch.14b118856b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1435352321
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -629,10 +647,26 @@ mapAliases ({
> [...]
> +
> +        services.nextcloud.package = pkgs.nextcloud26;
> +
> +    in your NixOS config.
> +
> +    WARNING: if you were on Nextcloud 24 you have to upgrade to Nextcloud 25
> +    first on 23.05 because Nextcloud doesn't support upgrades across multiple major versions!
> +  ''; # Added 2023-10-13

Disregard my previous comment about the message being removed.
