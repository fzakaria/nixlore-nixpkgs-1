From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 07 Jun 2024 23:59:37 +0000
Message-ID: <274052.rc1631785926@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1631785926
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,306 @@
> [...]
> +            pantalaimon, in order to enable E2EE support.
> +            If `true`, accessToken is ignored and the username/password below will be
> +            used instead. The access token of the bot will be stored in /var/lib/draupnir.
> +          '');
> +
> +          username = lib.mkOption {
> +            type = lib.types.str;
> +            description = ''

I'd suggest adding a default here: 
```
default = "draupnir";
```
