From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 12:50:12 +0000
Message-ID: <325357.rc1668572800@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668272585@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668272585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668572800
X-GitHub-Login: AndersonTorres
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

Maybe it was from a time Java applets were very typical. And, we know, backwards compatibility...
