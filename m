From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Thu, 19 Dec 2024 18:23:27 +0000
Message-ID: <365787.c2555503392@nixpkgs.nixlore.dev>
In-Reply-To: <365787@nixpkgs.nixlore.dev>
References: <365787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365787#issuecomment-2555503392
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing!

> I would think this would be in 24.11 since it is not setup to be backported to 24.05.

24.11 is already released and is now tracking the release-24.11 branch; master is for the next release.  We'll need another PR to backport:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
