From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Tue, 03 Sep 2024 07:14:15 +0000
Message-ID: <338962.c2325769219@nixpkgs.nixlore.dev>
In-Reply-To: <338962@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#issuecomment-2325769219
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `mkosi qemu` may work now. It does build and pass the unit tests. Could you also verify, and then perhaps remove the `broken` tag?

It builds, but it still doesn't work unfortunately (For the reason mentioned in the code). I'd have to invest more time into finding the root cause, which I currently can't do for this as I'm fixing the package as part of work, and `mkosi qemu` is not a feature that we currently use. If I find some time on a weekend, I'll try and get to fixing it.
