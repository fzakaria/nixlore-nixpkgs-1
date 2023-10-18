From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grow-partition: Resize partition online instead of in initrd
Date: Wed, 18 Oct 2023 21:57:47 +0000
Message-ID: <261449.rc1364581757@nixpkgs.nixlore.dev>
In-Reply-To: <261449.patch.b756441de221@nixpkgs.nixlore.dev>
References: <261449@nixpkgs.nixlore.dev> <261449.patch.b756441de221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261449#discussion_r1364581757
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grow-partition.nix b/nixos/tests/grow-partition.nix
> @@ -0,0 +1,79 @@
> +# Tests that you can boot from an external disk image with the qemu-vm module.

This comment is outdated
