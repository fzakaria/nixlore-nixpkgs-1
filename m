From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 21:05:13 +0000
Message-ID: <284874.c1917892017@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1917892017
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, are you saying that is the qemu command line when the tests fail? Looking at https://github.com/baloo/lanzaboote/blob/baloo/qemu-smm/nix/tests/lanzaboote.nix plus `nixos/modules/virtualisation/qemu-vm.nix` I don't see where `cfi.pflash01` is set to `secure = on`.
