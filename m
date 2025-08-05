From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Tue, 05 Aug 2025 20:00:59 +0000
Message-ID: <347275.c3156464858@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-3156464858
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd preferable to discuss such issues either in discourse or a new issue, but not necessarily 8 months later in a long closed PR

> Could support be added for qcow images directly? Like as a image variant

That's supported, as `qemu` and `qemu-efi` variants. 

> is there any way to pass any override to the vm or process thats building the vm?

Not really, except for overriding the specific system.build.image attribute all together, as make-disk-image.nix does not allow such overrides IMO.
