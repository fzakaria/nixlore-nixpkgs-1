From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 03 Jan 2025 11:13:34 +0000
Message-ID: <361759.rc1901686388@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901671512@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901671512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1901686388
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      extraConfig = lib.mkOption {
> +        type = lib.types.lines;
> +        default = "";
> +        description = ''
> +          Configuration options that will be written to the configuration file.
> +        '';
> +        example = ''

Hi,

I based myself on the previous modules.

Best Regards
