From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: import virtualisation/qemu-vm.nix unconditionally
Date: Wed, 04 Sep 2024 11:09:01 +0000
Message-ID: <339511.c2328611982@nixpkgs.nixlore.dev>
In-Reply-To: <339511@nixpkgs.nixlore.dev>
References: <339511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339511#issuecomment-2328611982
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just remembered my original recent motivation for changing this: nixos tests ignore things set in `vmVariant`, which seems like the wrong behaviour to me since the machines are being run as VMs.

In trying to get that working I found `vmVariant` confusing and hard to work with, and making `qemu-vm.nix` work like a normal module fixes this for free.
