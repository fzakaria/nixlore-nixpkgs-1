From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] create categories.nix
Date: Mon, 08 Jul 2024 12:50:53 +0000
Message-ID: <325357.rc1668574443@nixpkgs.nixlore.dev>
In-Reply-To: <325357.rc1668270558@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev> <325357.rc1668270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357#discussion_r1668574443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,949 @@
> [...]
> +      relatedCategories = [];
> +    };
> +    ircClient = {
> +      name = "ircClient";
> +      description = ''
> +      '';
> +      relatedCategories = [];
> +    };

Along the conversations of RFC 146, it was cited the integration with Appstream.
