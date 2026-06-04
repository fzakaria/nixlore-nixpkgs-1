From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Thu, 04 Jun 2026 19:53:50 +0000
Message-ID: <375846.rc3358502536@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc3355173314@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc3355173314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3358502536
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +    services.rundeck.database.port = lib.mkDefault (
> +      if cfg.database.type == "postgresql" then
> +        5432
> +      else if cfg.database.type == "mysql" then
> +        3306
> +      else
> +        null
> +    );

Hi,

Thank for your review im go to check that tomorrow.

Best Regards
