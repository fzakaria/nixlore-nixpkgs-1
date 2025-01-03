From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 03 Jan 2025 11:11:21 +0000
Message-ID: <361759.rc1901684872@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901671057@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901671057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1901684872
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    systemd.services.glpi-agent = {
> +      description = "GLPI Agent";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} --conf-file /etc/glpi-agent/agent.cfg --vardir /var/lib/glpi-agent/var --daemon --no-fork";

Hi,

Thank you for your feedback.
1. Same here Why you want to inject directly ?
2. What would be your suggestion on this ?

Best Regards
