From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Mon, 23 Jun 2025 17:41:03 +0000
Message-ID: <407742.rc2162134340@nixpkgs.nixlore.dev>
In-Reply-To: <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev> <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#discussion_r2162134340
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
> @@ -0,0 +1,449 @@
> [...]
> +          ++ cfg.gunicorn.extraArgs
> +          ++ [ "meet.wsgi:application" ]
> +        );
> +      } // commonServiceConfig;
> +    };
> +
> +    systemd.services.lasuite-meet-celery = {
> +      description = "Meet Celery broker from SuiteNumérique";

```suggestion
      description = "Celery broker for Meet from SuiteNumérique";
```

Would that be more correct?
