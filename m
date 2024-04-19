From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Fri, 19 Apr 2024 16:54:45 +0000
Message-ID: <305286.rc1572659757@nixpkgs.nixlore.dev>
In-Reply-To: <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1572659757
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.devpi-server;
> +  serverDir = "/var/lib/devpi";
> +in
> +{
> +  options.services.devpi-server = {
> +    enable = mkEnableOption (mdDoc "Devpi Server");

```suggestion
    enable = mkEnableOption "Devpi Server";
```

mdDoc expresions can be removed
