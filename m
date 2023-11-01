From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 01 Nov 2023 03:18:26 +0000
Message-ID: <264552.rc1378353168@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1378353168
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +      '';
> +    };
> +    interval = mkOption {
> +      type = types.int;
> +      default = 5;
> +      description = ''
> +        The kick interval, i.e. how often watchdogd(8) should reset the WDT timer.
> +        Defaults to 5 seconds.

```suggestion
        The kick interval, i.e. how often {manpage}`watchdogd(8)` should reset the WDT timer.
```
