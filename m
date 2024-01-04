From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Thu, 04 Jan 2024 12:32:32 +0000
Message-ID: <272501.rc1441696648@nixpkgs.nixlore.dev>
In-Reply-To: <272501.rc1417928439@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.rc1417928439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1441696648
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};
> +
> +    networking.firewall.allowedTCPPorts = [ 21115 21116 21117 21118 21119 ];
> +    networking.firewall.allowedUDPPorts = [ 21116 ];
> +
> +    systemd.slices.rustdesk = {

fixed!
