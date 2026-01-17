From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Sat, 17 Jan 2026 16:51:43 +0000
Message-ID: <374132.rc2701276150@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917308293@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917308293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r2701276150
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/vencloud.nix b/nixos/tests/web-servers/vencloud.nix
> @@ -0,0 +1,28 @@
> [...]
> +        enable = true;
> +        openFirewall = true;
> +      };
> +    };
> +
> +    testScript = ''
> +      server.start()
> +      server.wait_for_unit("vencloud.service" "vencloud-redis.service")

Again this was fixed.
