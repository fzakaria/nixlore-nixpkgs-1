From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_27: remove
Date: Sat, 01 Jun 2024 16:45:49 +0000
Message-ID: <316456.c2143510487@nixpkgs.nixlore.dev>
In-Reply-To: <316456@nixpkgs.nixlore.dev>
References: <316456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316456#issuecomment-2143510487
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kind of don't understand this argument, since it hasn't been deprecated by upstream yet, why do we need to remove them early because it will be deprecated in the next release (six months later)?

I've been there too...

* https://github.com/NixOS/nixpkgs/issues/313252#issuecomment-2121309843

* https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/cluster/k3s#k3s-versions

> Can't we just remove them when they're deprecated?

Yes... It needs to be tracked then:

> 1.27 enters maintenance mode on 2024-04-28 and End of Life is on 2024-06-28.
> 1.28 enters maintenance mode on 2024-08-28 and End of Life is on 2024-10-28.
> 1.29 enters maintenance mode on 2024-12-28 and End of Life is on 2025-02-28.
> 1.30 enters maintenance mode on 2025-04-28 and End of Life is on 2025-06-28.

But notice, the target (from referenced docs):

> In this scenario even though k3s 1.24 is still technically supported when the NixOS 23.05 release is cut, since it goes EOL before the NixOS 23.11 release is made, we would not want to include it. Similarly, k3s 1.25 would go EOL before NixOS 23.11.

As version 1.30 is available now. Users should be using it. And other versions are discouraged of use already. But yes, we can wait longer. I think your point is fair.
