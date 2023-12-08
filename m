From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Fri, 08 Dec 2023 09:34:25 +0000
Message-ID: <270611.rc1420175343@nixpkgs.nixlore.dev>
In-Reply-To: <270611.rc1417651648@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev> <270611.rc1417651648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#discussion_r1420175343
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -62,7 +62,7 @@ let
>            modules =
>              [ ../modules/installer/netboot/netboot.nix
>                ../modules/testing/test-instrumentation.nix
> -              { key = "serial"; }
> +              { key = "serial"; boot.initrd.systemd.enable = true; }

You're right, I dropped that change.

If you tell me where I could still add it as a separate test.
