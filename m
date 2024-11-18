From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.deviceTree: update doc
Date: Mon, 18 Nov 2024 23:30:58 +0000
Message-ID: <293983.rc1847436916@nixpkgs.nixlore.dev>
In-Reply-To: <293983.patch.7245182a42b3@nixpkgs.nixlore.dev>
References: <293983@nixpkgs.nixlore.dev> <293983.patch.7245182a42b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293983#discussion_r1847436916
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -28,6 +28,8 @@ let
>          description = lib.mdDoc ''
>            Path to .dts overlay file, overlay is applied to
>            each .dtb file matching "compatible" of the overlay.
> +          The overlay must follow the overlay fortmat described

```suggestion
          The overlay must follow the overlay format described
```
Typo, also repeated below
