From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Thu, 14 Nov 2024 11:48:26 +0000
Message-ID: <355716.rc1842088218@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1842088218
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,297 @@
> [...]
> +                description = ''
> +                  The https port to listen on, default `null`, set it to non `null` to enable `https`.
> +                '';
> +              };
> +              cert_file = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                description = "Path of cert file";

```suggestion
                description = "Path of cert file.";
```
