From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 04:43:42 +0000
Message-ID: <362772.rc1877297619@nixpkgs.nixlore.dev>
In-Reply-To: <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877297619
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shadps4.nix b/nixos/tests/shadps4.nix
> @@ -0,0 +1,142 @@
> [...]
> +  };
> +
> +  nodes.machine =
> +    { config, pkgs, ... }:
> +    {
> +      imports = [ ./common/x11.nix ];
> +
> +      services.xserver.enable = true;

```suggestion
```
This is already enabled by ./common/x11.nix
