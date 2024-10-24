From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Thu, 24 Oct 2024 13:37:18 +0000
Message-ID: <349861.c2435322676@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#issuecomment-2435322676
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the great work! I'm going traveling tomorrow, but will have a look as soon as I can after that.
> 
> I'm thinking we might consider looking at getting the tests to pass as well, there was a fork referenced in the RT issue here that could have some interesting patches for that:
> 
> https://github.com/michal-josef-spacek/Net-SNMP
> 
> What do you think @zakame?

I've got the tests working, just needed to add `/etc/protocols` since it uses `getprotobyname`.

> ... also if there are some test for the new algos somewhere, that would also be great so we can make sure this keeps working going forward

That sounds like a very good idea. I'm working on it.

Safe travels!
