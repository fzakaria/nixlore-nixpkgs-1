From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix minor issue in actual service
Date: Mon, 16 Jun 2025 00:35:30 +0000
Message-ID: <415852.c2974804896@nixpkgs.nixlore.dev>
In-Reply-To: <415852@nixpkgs.nixlore.dev>
References: <415852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415852#issuecomment-2974804896
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's because systemd `StateDirectory` is in `/var/lib`. You can't just change this to anything else.

Oh okay, this PR can probably be closed then. I've had trouble getting systemd to play nice with my desire to put all my NAS mounts on /media:

https://github.com/sebastianrasor/nix-config/blob/main/modules/nixos/actual.nix

For Actual I ended up just mounting to the expected directory in /var/lib.
