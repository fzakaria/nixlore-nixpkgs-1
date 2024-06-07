From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 07 Jun 2024 23:56:53 +0000
Message-ID: <274052.rc1631785360@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1631785360
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,306 @@
> [...]
> +    package = lib.mkPackageOption pkgs "draupnir" { };
> +
> +    accessTokenFile = lib.mkOption {
> +      type = with lib.types; nullOr path;
> +      default = null;
> +      description = ''
> +        File containing the access token for Draupnir's Matrix account.
> +        Make sure this does not contain newlines if writing manually: `:set nofixeol` for vim or -L for nano.

```suggestion
        Make sure this does not contain newlines if writing manually: `:set noeol nofixeol` for vim or -L for nano.
```
