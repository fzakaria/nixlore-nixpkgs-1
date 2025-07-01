From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.{qtile,qtile-extras}: Seperate to distint tests
Date: Tue, 01 Jul 2025 11:50:39 +0000
Message-ID: <421427.c3023637414@nixpkgs.nixlore.dev>
In-Reply-To: <421427@nixpkgs.nixlore.dev>
References: <421427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421427#issuecomment-3023637414
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got it. Having thought about it some more, I prefer the duplication anyway, because it is somewhat easier to understand, about as easy to maintain (it's only 1 duplicate) and it's easier to add assertions to one test but not the other, if anyone is interested in developing them further, and that should just be a matter of time.
> 
> The timeout does seem to be a problem. It's not clear which one is causing it, but this should help, two separate ofborg lines:
> 
> @ofborg build nixosTests.qtile @ofborg build nixosTests.qtile-extras

Not familiar wit @ofborg but both tests build in matter of seconds on my desktop
