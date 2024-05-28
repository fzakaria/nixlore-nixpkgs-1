From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 28 May 2024 18:32:47 +0000
Message-ID: <314440.rc1617736728@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1617736728
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,515 @@
> [...]
> +                  };
> +                };
> +              };
> +              routingMaxAge = mkOption {
> +                type = types.ints.positive;
> +                default = 7 * 24 * 60 * 60; # 1 week
> +                defaultText = "7 * 24 * 60 * 60";
> +                description = "How long to keep a routing table entry before being pruned";

```suggestion
                description = "How many seconds to keep a routing table entry before being pruned.";
```
