From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Tue, 18 Nov 2025 08:47:33 +0000
Message-ID: <410533.rc2536906834@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2534346653@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2534346653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2536906834
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.md b/nixos/modules/services/monitoring/librenms.md
> @@ -0,0 +1,94 @@
> [...]
> +```nix
> +{
> +  networking.firewall.allowedTCPPorts = [
> +    514 # Required for Syslog
> +  ];
> +  networking.firewall.allowedUDPPorts = [
> +    514 # Required for Syslog
> +  ];

That was already discussed here and decided against.
