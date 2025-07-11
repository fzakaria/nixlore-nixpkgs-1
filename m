From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datalad: 1.2.0 -> 1.2.1
Date: Fri, 11 Jul 2025 23:54:04 +0000
Message-ID: <424353.c3064298796@nixpkgs.nixlore.dev>
In-Reply-To: <424353@nixpkgs.nixlore.dev>
References: <424353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424353#issuecomment-3064298796
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cc maintainer: @renesat 
> 
> P.S. I (and the bot!) cannot add you as a reviewer because you haven't accepted your invitation to the NixOS org. Please see https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers for instructions.


Yeah, I should submit to mentainer. Just thinking, so far not much PR has done for this :) 
It seems like it should have been submitted via Issue earlier or am I wrong? Or maybe I got it all wrong again...

In general, we can merge, there are no major changes there. `datalad-gooey` and `datalad-next` are not built for reasons related to `setuptools`, not `datalad`.
