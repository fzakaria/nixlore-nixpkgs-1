From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 20:23:58 +0000
Message-ID: <332229.c2278689804@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278689804
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's definitely not a security fix but rather can be considered a package addition, which is a valid reason for backport. The diff is indeed large, but the `linux` section is more or less the same (ignoring the indentation changes).
> 
> 
> 
> If we choose to not backport this, it will be harder to backport version upgrades in future. The changes for the `linux` section is very insignificant. 

I agree. Alright, on the grounds that the Linux side is mostly unchanged, let's backport it - though I'm expecting some manual changes required (as they were in the last)
