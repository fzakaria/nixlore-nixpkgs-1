From: "starkca90" <starkca90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Sun, 15 Sep 2024 03:38:12 +0000
Message-ID: <341867.c2351339735@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2351339735
X-GitHub-Login: starkca90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be misremembering, but I vaguely recall some directory change back in 6.9 or something and I got similar errors.

Root of my problem was my boot.kernelPackages was using one repo and some other kernel line or module or something was using a more up to date repo (was working around some other out dated package or something). 

I ended up switching the entry that was using my "non-standard" package repo back to NixOS and was back in business.
