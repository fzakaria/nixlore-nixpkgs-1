From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Thu, 20 Feb 2025 17:22:20 +0000
Message-ID: <372911.rc1964049557@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1964049557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gokapi.nix b/nixos/tests/gokapi.nix
> @@ -0,0 +1,26 @@
> [...]
> +    meta.maintainers = with lib.maintainers; [ delliott ];
> +
> +    nodes.machine =
> +      { pkgs, ... }:
> +      {
> +        services.gokapi = {
> +          enable = true;
> +          environment.GOKAPI_PORT = toString port;

```suggestion
          environment.GOKAPI_PORT = port;
```
