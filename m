From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 08:14:08 +0000
Message-ID: <417811.c2990221187@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2990221187
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test collection is breaking on aarch64-Linux, probably due to a missing package that's used in the tests. That doesn't mean the package is broken.

I'll try to look into that, when I get time. It may end up being out of scope for this PR.

> ~~In fact, we had it building and running fine (via the vectorcode tests) already.~~ I can't confirm that. Could you run nixpkgs-review on the closed #417720? The outcome of that should determine whether to mark this as broken.

I tried running nixpkgs-review on it, but ran into https://github.com/Mic92/nixpkgs-review/issues/439 ([logs here](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15773727284)).

I've not setup emulation yet and I don't have access to any remote builders, so I can't test ARM Linux locally.

> You may want to peruse the diff in https://github.com/NixOS/nixpkgs/pull/412528/commits/61265017a39b23227a8502fbfcdfce6b509f18e7 again in case something was missed.

I'll take another look when I get chance, but from a quick skim I can't see many inputs being _removed_ in that diff.

---

Thanks for steering me in the right direction.
