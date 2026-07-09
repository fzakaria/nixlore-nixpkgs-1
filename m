From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add sxwm window manager as a new package
Date: Thu, 09 Jul 2026 17:11:48 +0000
Message-ID: <408696.rc3553470355@nixpkgs.nixlore.dev>
In-Reply-To: <408696.patch.682795a44e7a@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev> <408696.patch.682795a44e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696#discussion_r3553470355
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +
> +  cfg = config.services.xserver.windowManager.sxwm;
> +
> +in
> +
> +{
> +

```suggestion
  meta.maintainers = [ lib.maintainers.Xano-verse ];
```
