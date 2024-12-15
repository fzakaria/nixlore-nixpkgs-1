From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Sun, 15 Dec 2024 22:48:41 +0000
Message-ID: <361759.rc1885916424@nixpkgs.nixlore.dev>
In-Reply-To: <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.patch.6a5dff7af0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1885916424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +            };
> +          };
> +          C = {
> +            "/etc/glpi-agent/agent.cfg" = {
> +              mode = "0644";
> +              user = "glpi-agent";
> +              group = "glpi-agent";
> +              argument = "${configFile}";

```suggestion
              argument = configFile;
```
