From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Wed, 13 Nov 2024 18:07:54 +0000
Message-ID: <355716.rc1840946227@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1840946227
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,290 @@
> [...]
> +                '';
> +              };
> +              https_port = lib.mkOption {
> +                type = lib.types.oneOf [
> +                  (lib.types.enum [ (-1) ])
> +                  lib.types.port
> +                ];
> +                default = (-1);

```suggestion
                default = -1;
```
Useless parentheses. Anyway, I'm not sure that -1 is better than null
