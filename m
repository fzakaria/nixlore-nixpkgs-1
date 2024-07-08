From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 09:06:50 +0000
Message-ID: <325357.rc1668272585@nixpkgs.nixlore.dev>
In-Reply-To: <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668272585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +    };
> +    ircClient = {
> +      name = "ircClient";
> +      description = ''
> +      '';
> +      relatedCategories = [];
> +    };
> +    java = {

or why java? Do we then also need rust, go, ruby, etc? Collecting such detailed metadata is not making this effort easier.
