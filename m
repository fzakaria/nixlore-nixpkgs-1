From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flarum: init at 1.8.1, module
Date: Sun, 02 Jun 2024 14:42:53 +0000
Message-ID: <311608.rc1623460534@nixpkgs.nixlore.dev>
In-Reply-To: <311608.patch.7ad171b5add5@nixpkgs.nixlore.dev>
References: <311608@nixpkgs.nixlore.dev> <311608.patch.7ad171b5add5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311608#discussion_r1623460534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,210 @@
> [...]
> +        database = "flarum";
> +        # database username
> +        username = "flarum";
> +        # database password
> +        password = "";
> +        # the prefix for the tables; useful if you are sharing the same database with another service
> +        prefix = "";
> +        # the port of the connection; defaults to 3306 with MySQL

Those comments aren't visible for people visiting search.nixos.org
