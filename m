From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Tue, 03 Dec 2024 22:16:37 +0000
Message-ID: <361573.c2515662608@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2515662608
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am "just" supporting a non mainline kernel, but also as ZFS user i like the change, as it makes users explicitly aware, that ZFS is likely just working stable with LTS kernel variants (as otherwise people might have to expect downgrades due to EOL dates) and if their either dont care or can handle the situation on their own, they can opt-in.

I assume non mainline variants will have to set the flags on their own according to their supported variants, correct (which is totally fine for me, just asking to that i dont get it wrong)?

> Looks good to me. I probably wouldn’t have set up my system with zfs last week if this warning had been there.

why that? zfs works totally fine with LTS kernels and as long as you dont have bleeding edge hardware that really requires a super recent kernel there is no issue with that IMHO. I'd judge more about the use cases and not about the kernel version, if there is not really a use case for having zfs in your setup, it might be not the best ideas anyways in the first place.
