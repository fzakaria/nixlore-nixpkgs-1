From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-555.58.02-6.9.9.drv
Date: Sun, 14 Jul 2024 14:40:35 +0000
Message-ID: <327116.c2227372644@nixpkgs.nixlore.dev>
In-Reply-To: <327116@nixpkgs.nixlore.dev>
References: <327116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327116#issuecomment-2227372644
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, ran the command `NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs/nixos-unstable#linuxPackages_latest.nvidiaPackages.stable -L` and it successfully built `nvidia-x11-555.58.02-6.9.9`.

However looking at your logs this error is very suspicious and makes me think the problem does not exist in the nvidia driver.

> /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-uvm/uvm_gpu_replayable_faults.c:599:18: internal compiler erro
r: Segmentation fault
