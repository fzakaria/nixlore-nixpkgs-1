From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add boot.tmp.useZram option
Date: Sat, 24 May 2025 14:50:52 +0000
Message-ID: <320917.rc2105849600@nixpkgs.nixlore.dev>
In-Reply-To: <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
References: <320917@nixpkgs.nixlore.dev> <320917.patch.af93b70ddccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320917#discussion_r2105849600
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1806,6 +1806,7 @@
>    ./system/boot/tmp.nix
>    ./system/boot/uki.nix
>    ./system/boot/unl0kr.nix
> +  ./system/boot/zram-as-tmp.nix
>    ./system/boot/uvesafb.nix

```suggestion
  ./system/boot/uvesafb.nix
  ./system/boot/zram-as-tmp.nix
```
In addition to the formatter we also check for sortedness in a few places, including here.

Changes look okay
