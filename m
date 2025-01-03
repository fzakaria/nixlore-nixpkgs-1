From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 03 Jan 2025 11:10:12 +0000
Message-ID: <361759.rc1901684001@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901670960@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901670960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1901684001
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +            mode = "0755";
> +            user = "glpi-agent";
> +            group = "glpi-agent";
> +          };
> +        };
> +      };
> +
> +      "02-glpi-agent-conf" = {

Hi,

Thank you for your feedback.
1. Why using `environment.etc` ?
2. What would be your suggestion on this ?

Best Regards
