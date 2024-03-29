From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious-router: init module
Date: Fri, 29 Mar 2024 07:44:30 +0000
Message-ID: <299866.rc1544190819@nixpkgs.nixlore.dev>
In-Reply-To: <299866.patch.19b2b8046dbe@nixpkgs.nixlore.dev>
References: <299866@nixpkgs.nixlore.dev> <299866.patch.19b2b8046dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299866#discussion_r1544190819
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/invidious-router.nix b/nixos/modules/services/misc/invidious-router.nix
> @@ -0,0 +1,121 @@
> [...]
> +        Configuration for invidious-router.
> +        Check https://gitlab.com/gaincoder/invidious-router#configuration
> +        for configuration options.
> +      '';
> +    };
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.invidious-router;

```suggestion
      default = pkgs.invidious-router;
      defaultText = lib.literalExpression ''"''${pkgs.invidious-router}"'';
```
