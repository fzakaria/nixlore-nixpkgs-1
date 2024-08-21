From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour_7: fix build with Python 3.12
Date: Wed, 21 Aug 2024 11:04:53 +0000
Message-ID: <336093.r2250490785@nixpkgs.nixlore.dev>
In-Reply-To: <336093@nixpkgs.nixlore.dev>
References: <336093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336093#pullrequestreview-2250490785
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a  ton for the fix!

Builds and runs just fine:
Result of `nixpkgs-review pr 336093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ardour_7

I'm a bit torn.
On the one hand, you make a good point:  if apparently nobody is using it, why keep ``ardour_7`` around?
On the other hand: IMHO, Ardour 8 is still a lot less stable than Ardour 7, and if I was to do a recording project, I'd opt for 7, so I like that it's still around.

I will add ``ardour_7`` to my config, so at least I will notice sooner if it breaks again.
Would that be an acceptable compromise to you?

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
