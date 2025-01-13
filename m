From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 13 Jan 2025 06:24:59 +0000
Message-ID: <368739.c2586252676@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2586252676
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Cant i just remove the `/nixt` folder now by `rm -rf /nixt`?
> 
> Should be so! I was planning for a no-external-boot no-force-poweroff transition, once you are OK doing things from a Ubuntu Live image, things get simpler.

Yep, i unfortunately made mistakes as stated above due to which well... i couldn't go according to your plan of `no-external-boot no-force-poweroff transition`
but yes things did get simple with Ubuntu live image

> On separate `/var/`: I have separate `/` `/nix` `/home` `/root` `/var` `/var/db` `/var/log` `/tmp` (and `/boot` on `vfat`)
> 
> `/var/db` has some pretty large PostgreSQL stuff.
> 
> It separates the mess-ups with runaway filling one of the partitions.

I really want to say this is extreme, 
but ever since i learnt about lvm i am becoming like you slowly but surely
I am already planning to have a seperate
`/` `/nix` `/home` `/root` `/var` `/tmp` and `/boot`

Also was wondering how much storage did you give for `/tmp`? or how much ideally should i give for my `/tmp`?
and i know you use PostgreSQL so instead of asking about how much you gave, how much should i keep for my /var as well currently my var is around 4Gb?
(I still haven't fully understood the linux folders, however i do know what each folder does and required for)
