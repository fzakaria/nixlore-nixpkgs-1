From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Fri, 29 Nov 2024 02:13:26 +0000
Message-ID: <359365.rc1862843519@nixpkgs.nixlore.dev>
In-Reply-To: <359365.rc1862724919@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.rc1862724919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1862843519
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
> @@ -13,36 +22,37 @@ in
> [...]
> +      "boot.panic_on_fail"
> +    ];
> +    boot.initrd.kernelModules = [
> +      "hv_vmbus"
> +      "hv_netvsc"
> +      "hv_utils"
> +      "hv_storvsc"
> +    ];

I have added more comments in the latest iteration, covering kernel modules, accelerated networking and grub configurations. Please let me know your thoughts.
