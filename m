From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 27 Jan 2025 13:10:07 +0000
Message-ID: <308720.rc1930503866@nixpkgs.nixlore.dev>
In-Reply-To: <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1930503866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,126 @@
> [...]
> +      default = null;
> +      example = lib.literalExpression ''
> +        /run/secrets/environment
> +      '';
> +      description = ''
> +        File containing environment variables to be passed to the PixivFE service.
> +
> +        See `systemd.exec(5)` for more information.

```suggestion
        See EnvironmentFile in {manpage}`systemd.exec(5)` for more information.
```
