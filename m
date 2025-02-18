From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 11:39:29 +0000
Message-ID: <374647.rc1959570984@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743223@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1959570984
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/headless-client.nix b/nixos/modules/services/networking/firezone/headless-client.nix
> @@ -0,0 +1,148 @@
> [...]
> +        Type = "exec";
> +        LoadCredential = [ "firezone-token:${cfg.tokenFile}" ];
> +
> +        DeviceAllow = "/dev/net/tun";
> +        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
> +        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
> +
> +        # Hardcoded values in the client :(

Fair enough :)
