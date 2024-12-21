From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgs, nixos)/unl0kr - update to accomodate upstream changes
Date: Sat, 21 Dec 2024 01:41:12 +0000
Message-ID: <362825.rc1894530931@nixpkgs.nixlore.dev>
In-Reply-To: <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
References: <362825@nixpkgs.nixlore.dev> <362825.patch.66e4c2103dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362825#discussion_r1894530931
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-unl0kr.nix b/nixos/tests/systemd-initrd-luks-unl0kr.nix
> @@ -1,75 +1,109 @@
> [...]
> -        "-vga virtio"
> -      ];
> +      micro
> +      nano
> +    ];
> +  in
> +  {
> +    name = "systemd-initrd-luks-unl0kr"; # How to run an interactive test: `nix run .#nixosTests.systemd-initrd-luks-unl0kr.driverInteractive'

Please don't include comments that are explained in the test framework's documentation.
