From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Wed, 23 Jul 2025 20:44:15 +0000
Message-ID: <413039.c3110115679@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-3110115679
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not an acceptable cost because a UKI is at least 23MiB in size (often 2-3x larger), and one of those for every generation wastes an awful lot of space on /boot

I strongly disagree that it's not an acceptable cost. Maybe you wouldn't want to push it as a default, but it should be supported with an option flag. To me, actually using space on the ESP sounds like a *perfectly* acceptable "cost" – why the obsession with disk space golfing?! We're living in an age where 512GB NVMe SSDs are cheap and A/B setups with 2 fixed copies of the *entire OS* are commonplace (from Android and ChromeOS to Vanilla OS and ParticleOS). A 1GiB ESP could fit the UKIs for the last *42* generations (without profiles etc.) if each is 24MiB. And I wouldn't even want to keep more than a couple generations around anyway!
