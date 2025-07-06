From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Sun, 06 Jul 2025 18:16:53 +0000
Message-ID: <421549.c3042321473@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3042321473
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not true that the behaviour has been unchanged for the last 6 years. Only VMs created after #365435 are affected. (This is also the reason why the issue about the breakage has only been raised this year.)

I wonder if I'm misunderstanding your point, but it reads like you are stating UEFI image issues due to changing nix store paths weren't a problem because we weren't able to get libvirt create UEFI backed VMs (for x86_64, aarch64, riscv, ...) in the first place. If that's the point you are intending to make, certainly that's the case. If you are stating, creation of UEFI backed VMs before #365435 was possible and did not suffer from post configuration switch path invalidation issues, then I'd love to stand corrected, if you can point me towards a working old setup; I can try to replicate a few things from the past to make this PR possibly simpler.
