From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {dosbox,dosbox-x}: Fix modem & IPX support, fix crash with Windows 3.0
Date: Thu, 30 Nov 2023 17:06:56 +0000
Message-ID: <271207.c1834181609@nixpkgs.nixlore.dev>
In-Reply-To: <271207@nixpkgs.nixlore.dev>
References: <271207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271207#issuecomment-1834181609
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Windows installation to boot in dosbox-x, and [I don't see any obvious commits](https://github.com/joncampbell123/dosbox-x/compare/dosbox-x-v2023.10.06...master) that could affect this. If you can bisect this to figure out which commit fixed it then I'd be willing to apply that as a patch & backport it to 23.11. I'd rather not bump the whole package to unstable.

Edit: Bisected it myself, patch is included.
