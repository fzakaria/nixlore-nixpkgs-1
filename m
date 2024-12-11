From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Wed, 11 Dec 2024 15:26:36 +0000
Message-ID: <364239.r2496027724@nixpkgs.nixlore.dev>
In-Reply-To: <364239@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#pullrequestreview-2496027724
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this on a hetzner cloud machine, which ran into https://github.com/NixOS/nixpkgs/issues/364006 before. Works as expected with this, thanks a lot! 

Nice catch with the missing /proc. I think we can iteratively improve the situation around TMPDIR and plenty of other yak-shaving opportunities later on, but this at least unblocks nixos-install with etc.overlay! :)

Reviewed-by: phaer <phaer@users.noreply.github.com>
