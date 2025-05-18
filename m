From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 May 2025 14:27:10 +0000
Message-ID: <287923.c2889021090@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2889021090
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This kind of nit is just discouraging contributors on the other hand.

I do not share that view, but I fully respect your opinion and can live with it.

@fsnkty: I sincerely hope I did not discourage you. That was never my intention.

> There's no consensus on this, so let's not impose stylistic nits (particularly on a PR over a year old!)

I hadn't noticed the age of the PR when reviewing it. That said, to be honest, I do not believe the age of a PR should matter all that much when it comes to improving code quality. As reviewers, our role is to ensure that what gets merged is as solid and maintainable as possible.
While some might consider these comments mere "nits", I find that small things (such as consistent use of `lib.optional` vs. `lib.optionals`) often lead to subtle bugs or make future refactoring more difficult. I mention them based on patterns I have observed repeatedly while reviewing contributions to this project.

> If you want it changed, make a treewide and have CI enforce it.

That would certainly be ideal, but it also requires significant effort and coordination; something I am trying to avoid precisely by flagging such issues during regular reviews, rather than letting them accumulate.

Edit: To illustrate this, the `handleTest` vs `runTest` (https://github.com/NixOS/nixpkgs/issues/386873) situation could also be considered as a _nit_, but then after it is most of the time to work of a sole contributor to migrate everything, and honestly, I don't think this should happen. That's the reason why I ask to change those _nits_ as soon as possible.
