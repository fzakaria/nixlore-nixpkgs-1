From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 21:02:44 +0000
Message-ID: <278526.rc1480537175@nixpkgs.nixlore.dev>
In-Reply-To: <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480537175
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      type = lib.types.bool;
> +      default = false;
> +      description = lib.mdDoc ''Open port in the firewall for the Overseerr web interface.'';
> +    };
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 5055;
> +      description = lib.mdDoc ''The port which the Overseerr web UI should listen to.'';

```suggestion
      description = ''The port which the Overseerr web UI should listen to.'';
```
