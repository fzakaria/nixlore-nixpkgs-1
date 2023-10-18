From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Wed, 18 Oct 2023 02:27:46 +0000
Message-ID: <261704.rc1363030864@nixpkgs.nixlore.dev>
In-Reply-To: <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1363030864
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dublin-traceroute.nix b/nixos/modules/programs/dublin-traceroute.nix
> @@ -0,0 +1,43 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Whether to add dublin-traceroute to the global environment and configure a
> +          setcap wrapper for it.
> +        '';
> +      };

```suggestion
      enable = mkEnableOption (mdDoc ''
      dublin-traceroute, add it to the global environment and configure a setcap wrapper for it.
      '');
```
