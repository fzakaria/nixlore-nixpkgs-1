From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 09 Feb 2024 17:06:03 +0000
Message-ID: <287236.rc1484588809@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1484588809
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
>              options = {
>                port = mkOption {
>                  type = port;
> -                default = 51820;
> +                example = literalExpression "51820";
>                  description = ''
> -                  Port for the ${name} netbird interface.
> +                  A Wireguard port this client listens on.

```suggestion
                  Port the netbird client listens on.
```
