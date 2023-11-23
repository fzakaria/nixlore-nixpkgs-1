From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 23 Nov 2023 15:16:20 +0000
Message-ID: <263056.rc1403512192@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1403512192
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/README.md b/pkgs/os-specific/linux/kernel/README.md
> @@ -0,0 +1,27 @@
> [...]
> +        $ nix-env -f "<nixpkgs>" -iA ncurses
> +        $ export NIX_CFLAGS_LINK=-lncurses
> +        $ make menuconfig ARCH=arch
> +        ```
> +
> +    5.  Copy `.config` over the new config file (e.g., `config-2.6.22-i686-smp`).
> +
> +4.  Test building the kernel: `nix-build -A linuxKernel.kernels.kernel_2_6_22`. If it compiles, ship it! For extra credit, try booting NixOS with it.

```suggestion
4.  Test building the kernel:

   ```ShellSession
   $ nix-build -A linuxKernel.kernels.kernel_2_6_22
   ```
   
   If it compiles, ship it! For extra credit, try booting NixOS with it.
```
