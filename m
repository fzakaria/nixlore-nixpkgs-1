From: "tarantoj" <tarantoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 10 Mar 2024 03:45:54 +0000
Message-ID: <294641.rc1518716376@nixpkgs.nixlore.dev>
In-Reply-To: <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.patch.dd2c6f1840ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1518716376
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
> @@ -0,0 +1,103 @@
> [...]
> +        type = submodule (settings: {
> +          freeformType = attrsOf str;
> +        });
> +      };
> +      applications = mkOption {
> +        default = { };
> +        description = ''
> +          Confirguration for applications to be exposed to Moonlight. If this is set, no configuration is possible from the web UI, and must be by the `settings` attribute.

```suggestion
          Configuration for applications to be exposed to Moonlight. If this is set, no configuration is possible from the web UI, and must be by the `settings` attribute.
```
