From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Thu, 03 Oct 2024 20:50:28 +0000
Message-ID: <306533.rc1786830417@nixpkgs.nixlore.dev>
In-Reply-To: <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1786830417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -0,0 +1,132 @@
> [...]
> +          See online docs <https://tailscale.com/kb/1118/custom-derp-servers#prerequisites> on how to configure a different external port.
> +        '';
> +      };
> +
> +      port = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8010;
> +        description = "The port the derper process will listen on. This is not the port tailscale will connect to.";

To keep things simple, I decided to keep the default port 80 and 443 tcp for now.
