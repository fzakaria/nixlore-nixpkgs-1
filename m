From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix case-hack appearing in store image
Date: Sat, 12 Oct 2024 00:32:00 +0000
Message-ID: <347636.c2408267553@nixpkgs.nixlore.dev>
In-Reply-To: <347636@nixpkgs.nixlore.dev>
References: <347636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347636#issuecomment-2408267553
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur looks like the `qemu-vm-store` test is succeeding on `x86_64-linux` and `aarch64-linux` continues to fail for unrelated reasons 

Seems like it's always failed on `aarch64-linux`: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.qemu-vm-store.aarch64-linux/all
