From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 12:48:04 +0000
Message-ID: <302570.rc1557576031@nixpkgs.nixlore.dev>
In-Reply-To: <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1557576031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.nix b/nixos/modules/services/networking/jotta-cli.nix
> @@ -0,0 +1,41 @@
> [...]
> +with lib;
> +
> +let cfg = config.user.services.jotta-cli;
> +in {
> +  options = {
> +    user.services.jotta-cli = {
> +
> +      enable = mkEnableOption (mdDoc "Whether to enable the Jottacloud Command-line Tool.");

```suggestion

      enable = mkEnableOption "Jottacloud Command-line Tool";
```
