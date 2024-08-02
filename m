From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Fri, 02 Aug 2024 18:06:50 +0000
Message-ID: <330917.c2265896107@nixpkgs.nixlore.dev>
In-Reply-To: <330917@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265896107
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the possibility to replace linux_zen with Cachyos one

I see where you're coming from, but personally I don't understand the need to remove Zen. Add cachyos to the options if we absolutely NEED it (Yes, I'm well aware of the amount of kernels, but why rip one of the most common custom kernels out for a kernel that maybe only 1% of Linux users outside of the CachyOS distro use or even know about?) That would piss off a substantial amount of people as I recently noticed there are more people using Zen than I thought. Liquorix, I see rather rarely, but they exist, too. 

I get people coming from CachyOS want to keep using their cachyos kernel and I certainly do not want to disrespect the work @drakon64 has done but, again, I really don't see the point to replace Zen with it. 

Zen and lqx may seem like they are abandoned because they are both a couple of versions behind, but that's due to me having already packed up the PC for moving. I will try to update those kernels using the Mac, I'm currently using to write this message later. Hopefully the hash won't be messed up due to me doing it on aarch64-darwin instead of x86-64-linux.

Also the thing we have to keep in mind is that Zen and Liquorix is one file and if the decision to drop Zen is final, then we have the choice:

1. Get lqx back into it's own file
2. Get rid of both Zen and Liquorix. (Leaving me with no package left to maintain lol)
