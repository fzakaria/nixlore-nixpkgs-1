From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 02 Sep 2025 16:21:36 +0000
Message-ID: <421549.c3246007333@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3246007333
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi i noticed this PR creates symlinks for OVMF and AAVMF but the target files for AAVMF don't actually exist in the store path linked to.

Can you be more precise? I saw that behaviour with the `/run/libvirt/nix-ovmf/AAVMF_CODE.fd` and like but that's actually what's removed by this PR. The `/run/libvirt/nix-ovmf/edk2-aarch64-code.fd` symlink introduced by this PR points into the QEMU package and is not broken on my system.
