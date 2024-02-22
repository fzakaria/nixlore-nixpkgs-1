From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Thu, 22 Feb 2024 12:26:13 +0000
Message-ID: <287455.rc1499166182@nixpkgs.nixlore.dev>
In-Reply-To: <287455.rc1498425619@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.rc1498425619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1499166182
X-GitHub-Login: pinpox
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

The module failed to evaluate when nothing is set otherwise, so I added a empty default which is not `null``
