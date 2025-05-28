From: "seachdamh" <seachdamh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Wed, 28 May 2025 07:57:04 +0000
Message-ID: <408631.c2915347027@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2915347027
X-GitHub-Login: seachdamh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1.

I had try update 2 devices with btrfs filesystem from 24.11 to 25.05. Newer laptop (Ryzen 5800H + RTX3070 + 2 x NVE hdd btrfs), dualbut with Win11 (but on seperated discs) -  make it without problem, work fine @25.05

Older home small server (Atom D2550/2x sata hdd - Intel 530 + WD Blue 320 old (non ssd) disk, both with btrfs) crashed at first boot after update. I reverted to 24.11, delete generation for 25.05 from disc  and install upgrade again but still same effect/problem.
System don't boot to usable state at all. 

Now I revert this server to 24.11 - it work without problem on old channel/distro. No problems with disc or connectors. 
Raport of S.M.A.R.T are clean (and long test was made too to check discs status also).
