From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 05 Aug 2024 16:53:50 +0000
Message-ID: <264454.rc1704397921@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.6aafa6983ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1704397921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    users.groups.${cfg.group}.gid = config.ids.gids.portmaster;
> +
> +    systemd.services.portmaster = {
> +      enable = true;
> +      description = "Portmaster by Safing";
> +      documentation = [
> +        "https://safing.io"

```suggestion
```
