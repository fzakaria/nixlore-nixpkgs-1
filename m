From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Wed, 12 Mar 2025 09:46:45 +0000
Message-ID: <367406.c2717278675@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2717278675
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please if you're going to switch major versions of a library, test to make sure it actually works. Someone tried to do this several months ago, and a bunch of stuff didn't work.

I understand your point and I have tested already (and will test more before marking this as ready). That being said, I think we should be proactive concerning security issues, even at the cost of the possibility of breakage.  In my opinion, security vulnerabilities is more critical than breakage in general (in practice, it depends of many things of course). Let's not discourage ourselves to move forward, especially when next release is still 2 months away.

Also, as for any other package upgrades, I won't be exhaustive unfortunately.

> Seems better to mark v2 as broken, let the apps break, and let the maintainer fix it.

You mean "insecure" right? It is not broken per se. 

Anyway, I think we agree : by "not fixing", I meant "not switching to v3 yet". That's what I did there : make v3 the default, mark v2 as insecure, switch packages that were easy to switch, and defer the rest.

I'll mark this as ready when testing will be sufficient.
