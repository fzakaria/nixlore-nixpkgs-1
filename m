From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Wed, 21 Feb 2024 23:13:30 +0000
Message-ID: <287455.rc1498425619@nixpkgs.nixlore.dev>
In-Reply-To: <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1498425619
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
> @@ -0,0 +1,158 @@
> [...]
> +                keys, you can also set the tower_http key to some log level to get
> +                additional information request and response logs.
> +              '';
> +          };
> +        };
> +      };
> +
> +      default =  {};

```suggestion
```
does this not do nothing?
