From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Tue, 03 Dec 2024 22:28:15 +0000
Message-ID: <361573.c2515680116@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2515680116
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume non mainline variants will have to set the flags on their own according to their supported variants, correct (which is totally fine for me, just asking to that i dont get it wrong)?

Yes indeed. I'll let the xanmod maintainers know to set the flag accordingly ;)

I'll also take a look at all the other variants that might have LTS-based kernels.

> no wifi on 6.6.

Good that you mention it: It's implied but I wasn't sure whether we should call it out explicitly that using ZFS as your filesystem is simply not a valid option if you require a kernel newer than the latest LTS due to hardware support; that there is also the option of not using ZFS.
