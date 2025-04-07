From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:36:41 +0000
Message-ID: <375846.rc2030862417@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030862417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rundeck.nix b/nixos/tests/rundeck.nix
> @@ -0,0 +1,139 @@
> [...]
> +        services.rundeck = {
> +          enable = true;
> +          serverHostname = "defaultConf";
> +          adminUser = "admin";
> +          adminPassword = "password";
> +          database.type = "h2";
> +        };
> +        networking.firewall.allowedTCPPorts = [ 4440 ];

We should use the openFirewall option here
