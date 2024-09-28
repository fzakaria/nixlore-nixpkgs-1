From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Sat, 28 Sep 2024 19:50:31 +0000
Message-ID: <336633.rc1779744933@nixpkgs.nixlore.dev>
In-Reply-To: <336633.rc1779741169@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev> <336633.rc1779741169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#discussion_r1779744933
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      Drivers for several platform devices for TUXEDO notebooks:
> +      - Driver for Fn-keys
> +      - SysFS control of brightness/color/mode for most TUXEDO keyboards
> +      - Hardware I/O driver for TUXEDO Control Center
> +
> +      Can be used with the "hardware.tuxedo-drivers" NixOS module.
> +    '';
> +    maintainers = [ lib.maintainers.blanky0230 ];

I am not sure, whether I should add other people. But as they clearly want to develop this further, I could add them in the commit too.
