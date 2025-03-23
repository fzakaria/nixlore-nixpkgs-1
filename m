From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 15:51:41 +0000
Message-ID: <392018.rc2009150875@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009150875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,329 @@
> [...]
> +                };
> +                METRICS_BIND_NETWORK = mkDefaultOption "settings.METRICS_BIND_NETWORK" {
> +                  default = "unix";
> +                  description = ''
> +                    The network family that the metrics server should listen to.
> +
> +                    Accepts anything supported by Go's [`net.Listen`](https://pkg.go.dev/net#Listen). Common values are
> +                    `tcp` and `unix`.

```suggestion
                    Accepts anything supported by Go's [`net.Listen`](https://pkg.go.dev/net#Listen).
                    Common values are `tcp` and `unix`.
```
