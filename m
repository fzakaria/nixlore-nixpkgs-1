From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/waydroid: allow override waydroid, adopt
Date: Sun, 22 Jun 2025 08:24:25 +0000
Message-ID: <418875.rc2160262514@nixpkgs.nixlore.dev>
In-Reply-To: <418875.patch.ee0937ff0db7@nixpkgs.nixlore.dev>
References: <418875@nixpkgs.nixlore.dev> <418875.patch.ee0937ff0db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418875#discussion_r2160262514
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
> @@ -8,7 +8,6 @@
>  let
>    cfg = config.virtualisation.waydroid;
>    kCfg = config.lib.kernelConfig;
> -  kernelPackages = config.boot.kernelPackages;

Is this necessary?
