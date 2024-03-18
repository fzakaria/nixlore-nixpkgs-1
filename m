From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 16:36:57 +0000
Message-ID: <296867.rc1528893690@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1528893690
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -85,6 +101,31 @@ let
>        # depends on HAVE_VIRT_CPU_ACCOUNTING_GEN depends on 64BIT,
>        # so we can't force-enable this
>        RCU_LAZY                         = whenAtLeast "6.2" (option yes);
> +
> +      # Auto suspend Bluetooth devices at idle
> +      BT_HCIBTUSB_AUTOSUSPEND          = yes;

Oh yesssssss
