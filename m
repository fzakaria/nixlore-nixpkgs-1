From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caddy: `withPlugins` better error messages for untagged plugins
Date: Sun, 29 Dec 2024 14:44:49 +0000
Message-ID: <368657.rc1899144366@nixpkgs.nixlore.dev>
In-Reply-To: <368657.rc1899143455@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev> <368657.rc1899143455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657#discussion_r1899144366
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -7,19 +8,44 @@
> [...]
> +    fakeHash
> +    filter
> +    hasInfix
> +    length
> +    lessThan
> +    sort
> +    toShellVar
> +    ;

Neither. I particularly don't like but it doesn't hurt (as long you're not using `with lib`).
