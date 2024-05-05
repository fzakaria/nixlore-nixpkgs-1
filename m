From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Sun, 05 May 2024 13:09:30 +0000
Message-ID: <290715.c2094804483@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2094804483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My last force push fixes a problem I caused in `nodePackages` where dependencies would be completely ignored.
> 
> Edit: this introduced another problem. Perhaps I should run `nixpkgs-review` before pushing and not after ^^

Don't waste your memory on that - running nixpkgs-review on a PR that ofborg didn't fully evaluated yet requires a lot of memory, which will likely reduce your PC's performance. It also won't be much faster, so I'd stay patient instead :). You could of course at least check that the new attributes you introduced evaluate and build - that shouldn't require too much memory.
