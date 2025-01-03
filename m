From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glpi-agent: init
Date: Fri, 03 Jan 2025 12:21:01 +0000
Message-ID: <361759.rc1901735695@nixpkgs.nixlore.dev>
In-Reply-To: <361759.rc1901671215@nixpkgs.nixlore.dev>
References: <361759@nixpkgs.nixlore.dev> <361759.rc1901671215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361759#discussion_r1901735695
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/glpi-agent.nix b/nixos/modules/services/monitoring/glpi-agent.nix
> @@ -0,0 +1,118 @@
> [...]
> +      home = "/var/lib/glpi-agent";
> +    };
> +
> +    users.groups.glpi-agent = { };
> +
> +    systemd.tmpfiles.settings = {
> +      "01-glpi-agent-dirs" = {
> +        "/var/lib/glpi-agent" = {

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
