From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Sat, 05 Jul 2025 21:43:09 +0000
Message-ID: <420722.rc2187768455@nixpkgs.nixlore.dev>
In-Reply-To: <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev> <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#discussion_r2187768455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -142,20 +176,28 @@ in
> [...]
> +          address = "http://localhost:${toString matrix-conduit.settings.global.port}";
> +        }))
>        ]
>      );
>  
>      systemd.services.mautrix-whatsapp = {
> -      description = "Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix";
> +      description = "mautrix-whatsapp, a Matrix-Whatsapp puppeting bridge.";

```suggestion
      description = "Mautrix-WhatsApp, a Matrix-WhatsApp puppeting bridge";
```
