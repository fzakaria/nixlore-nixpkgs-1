From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] dnsmasq: 2.89 -> 2.90
Date: Wed, 14 Feb 2024 15:13:10 +0000
Message-ID: <288796.c1944034602@nixpkgs.nixlore.dev>
In-Reply-To: <288796@nixpkgs.nixlore.dev>
References: <288796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288796#issuecomment-1944034602
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For information, upstream maintainer advise against backporting only the security fixes so this upgrade is likely our best bet:

> The security fixes are conceptually complex, but they ended up touching 
> a lot of code, so backporting them is going to be difficult. I'd 
> encourage anyone who can to upgrade rather than backporting.

https://lists.thekelleys.org.uk/pipermail/dnsmasq-discuss/2024q1/017430.html
