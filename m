From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cook-cli: init module
Date: Fri, 18 Apr 2025 10:27:35 +0000
Message-ID: <399226.rc2050462171@nixpkgs.nixlore.dev>
In-Reply-To: <399226.patch.7fbf79c4aca9@nixpkgs.nixlore.dev>
References: <399226@nixpkgs.nixlore.dev> <399226.patch.7fbf79c4aca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399226#discussion_r2050462171
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cook-cli.nix b/nixos/modules/services/web-apps/cook-cli.nix
> @@ -0,0 +1,113 @@
> [...]
> +        type = lib.types.port;
> +        default = 9080;
> +        description = ''
> +          Which port cook-cli server will use.
> +        '';
> +      };
> +
> +      base-path = lib.mkOption {

```suggestion
      basePath = lib.mkOption {
```
