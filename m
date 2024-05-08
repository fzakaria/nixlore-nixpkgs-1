From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: fix build with Linux >= 6.8
Date: Wed, 08 May 2024 16:56:21 +0000
Message-ID: <309948.c2101012602@nixpkgs.nixlore.dev>
In-Reply-To: <309948@nixpkgs.nixlore.dev>
References: <309948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309948#issuecomment-2101012602
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, but long story short, the regression _does_ occur :/ I'm pretty disappointed upstream didn't fix this before merging. Oh well, guess we'll just follow upstream and use the workaround until they fix it upstream.

Yeah, not optimal. I hope upstream gets more time/motivation to work on this driver, as it brings a pretty compelling nice-to-have. Or that it eventually makes it into the Linux kernel.
