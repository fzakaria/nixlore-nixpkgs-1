From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: easier use of virtiofs
Date: Thu, 19 Sep 2024 17:25:06 +0000
Message-ID: <279179.c2361783390@nixpkgs.nixlore.dev>
In-Reply-To: <279179@nixpkgs.nixlore.dev>
References: <279179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279179#issuecomment-2361783390
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alois31 created #277845 which allows specifying vhost-user packages, and adds the json files into `/var/lib/qemu/vhost-user` - perhaps something similar could be done to put links for the binaries somewhere? The libvirt module (or package, not sure which) adds links to the qemu binaries into `/run/libvirt/nix-emulators/`, so maybe `/run/libvirt/nix-vhostuser` or similar?
