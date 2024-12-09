From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 16:18:30 +0000
Message-ID: <347797.rc1876277169@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876277169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +      };
> +  };
> +
> +  vppOpts =
> +    { name, ... }:
> +    {
> +      options = {
> +        enable = mkEnableOption "FD.io's Vector Packet Processor, a high-performance userspace network stack.";

```suggestion
        enable = mkEnableOption "FD.io's Vector Packet Processor, a high-performance userspace network stack";
```
