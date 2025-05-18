From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Sun, 18 May 2025 14:11:36 +0000
Message-ID: <392673.c2889013715@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-2889013715
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/402027 is now in unstable (and master). I thought I'd give it another shot to see if things are breaking now.

To my surprise they aren't. I removed all overrides. Libselinux, qemu (with ceph), f2fs, everything is back to normal.

And I have no idea why. Whoever fixed things, thanks a lot!
