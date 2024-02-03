From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: introduce options to set a sort-key for systemd-boot entries
Date: Sat, 03 Feb 2024 11:43:59 +0000
Message-ID: <283547.c1925295423@nixpkgs.nixlore.dev>
In-Reply-To: <283547@nixpkgs.nixlore.dev>
References: <283547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283547#issuecomment-1925295423
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka wdyt? Are we good to move forward with this?
We can then rebase the boot counting PR on top of this. I think in that case we should not add `"default"` to good entries, but just add something like`"z_"` or such to the bad configs to sort them at the bottom.
Like that we maintain the user-defined sorting for good entries (also relative to non-nixos entries) but still sort bad entries all the way at the bottom.
