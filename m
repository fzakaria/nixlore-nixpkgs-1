From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 15:51:28 +0000
Message-ID: <392018.rc2009150834@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009150834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,329 @@
> [...]
> +                # BIND and METRICS_BIND are defined in instance specific options, since global defaults don't make sense
> +                BIND_NETWORK = mkDefaultOption "settings.BIND_NETWORK" {
> +                  default = "unix";
> +                  description = ''
> +                    The network family that Anubis should listen to.
> +
> +                    Accepts anything supported by Go's [`net.Listen`](https://pkg.go.dev/net#Listen). Common values are
> +                    `tcp` and `unix`.

```suggestion
                    Accepts anything supported by Go's [`net.Listen`](https://pkg.go.dev/net#Listen).
                    Common values are `tcp` and `unix`.
```
