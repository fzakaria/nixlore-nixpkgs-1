From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Wed, 25 Jun 2025 22:23:15 +0000
Message-ID: <390150.c3006410514@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-3006410514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That they are possibly this flaky is... bad, but probably not something that we can fix. Some possible future directions
> 
>     1. Open a Bug report upstream and hope they fix this eventually
> 
>     2. Add a separate diff that disables these tests in nixpkgs, because our builder is (probably) too ~slow~ overloaded to handle them
> 
>     3. Just add them to the diff that disables tests broken in nixpkgs
> 
>     4. Investigate Deeper to find out why these tests break
> 
> 
> I am leaning towards option 2, but would like some guidance here, as I'm still a fairly new nixpkgs contributor.

I would encourage you to actually open a bug upstream. Maybe they will be able to give you additional information.
Simultaneously, you can disable the problematic tests. Don't forget to add a link to the corresponding upstream issue.
