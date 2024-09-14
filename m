From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should we remove the setup hook included with `paxctl`?
Date: Sat, 14 Sep 2024 08:46:06 +0000
Message-ID: <341722.c2350916704@nixpkgs.nixlore.dev>
In-Reply-To: <341722@nixpkgs.nixlore.dev>
References: <341722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341722#issuecomment-2350916704
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the grsecurity kernels are dead, why are when even keeping this paxctl command?
The last update of this tool was 10 years ago, the [website](https://pax.grsecurity.net/) seems equally dead, no one has touched the package in Nixpkgs since 2018. It seems clear to me it should just be dropped.

ping @thoughtpolice as maintainer of paxctl.
