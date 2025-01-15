From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 15 Jan 2025 08:45:55 +0000
Message-ID: <368739.c2591962107@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2591962107
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your `ncdu` screenshot says <4GiB. Not sure how much of this is `/var/log`, and what else do you had in `/var`

Yeah, my ncdu showed 3.8gb but when i checked the var/log it contained around 8gb so i assumed ncdu /var was wrong and actual capacity was 9Gb,
but as for what i had in /var i unfortunately don't really know now since i deleted the old root partition..
However i did use PostgreSQL apparently since while i was fixing, it showed me downloading PostgreSQL and keeping it in `/var/db`

> Let too many failed builds accumulate in `/tmp` and now I know that some Linux kernel builds in Nixpkgs (if done locally) need more than 15GiB of `/tmp` space. (But yeah, this is «trying to run the tests on staging», if you update your system from a revision where NixOS tests have passed on Hydra, kernel comes from binary cache)

i see.. I don't think i would face that issue anytime soon since i only use nixos-unstable (hopefully that doesn't need to run the tests)

Also i suddenly got a request to become a member of nixos organisation and tallied it with what led to coming the request
and found out,
Me being a maintainer automatically gives me a member status!
I know maintainer is not the same as actual member who can push merges and write access to any directory, while maintainer can only modify theirs
but Till now i thought, maintainer didn't receive member of nixos organisation, only members do!
Like i thought members can only make other users members
Am i understanding it correctly? or am i misunderstanding something?
