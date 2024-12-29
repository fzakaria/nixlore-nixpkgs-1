From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caddy: `withPlugins` better error messages for untagged plugins
Date: Sun, 29 Dec 2024 14:39:21 +0000
Message-ID: <368657.rc1899143455@nixpkgs.nixlore.dev>
In-Reply-To: <368657.patch.24e4a8e10380@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev> <368657.patch.24e4a8e10380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657#discussion_r1899143455
X-GitHub-Login: vincentbernat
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

Out of curiosity, is that a best practice? Is it explained somewhere?
