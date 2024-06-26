From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 26 Jun 2024 02:23:03 +0000
Message-ID: <316975.rc1653838701@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1653838701
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +            Note that the application option must be either a package or a
> +            list with package as the first element.
> +
> +            See https://github.com/Meumeu/WiVRn/blob/master/docs/configuration.md
> +          '';
> +          default = { };
> +          example = literalExpression ''

```suggestion
          example = literalExpression ''
            {
```
