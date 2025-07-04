From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 13:00:10 +0000
Message-ID: <422380.c3036200957@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3036200957
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about lowering the limit back to 10 but keep the change which allows to always assign first 10 instead of current behavior of not assigning anybody ? This can improve the situation until we have better solution.

That doesn't address the biggest issue: controlling __which__ 10.

I'm all for small iterative changes not needing to be perfect and complete solutions. But they must actually be improvements...

In this case, you could argue that requesting the first 10 using some undefined order is actually _worse_ than not requesting any reviews at all, for the reasons outlined in https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3035617259
