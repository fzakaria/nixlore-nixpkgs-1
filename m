From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services/journald: Fix regression with containers, as well as associated tests
Date: Tue, 20 May 2025 14:05:42 +0000
Message-ID: <384924.c2894560955@nixpkgs.nixlore.dev>
In-Reply-To: <384924@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924#issuecomment-2894560955
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick FYI: the PR linked above did merge 7f668e19ab5398ff25d2e72e2ce2dc3aeb0b799b verbatim and a modified form of 7ae6bd38bdf789530a6e40cab1332ecea2b66867 – the first two commits of this PR – since the upstream unit is now shipped (relying on its `Condition*` settings).
I'm not sure about the third commit here, but I think it is obsolete too due to that change.

Either way, thank you for your contribution (just in case; the changes are properly attributed to you, though it seems GitHub doesn't fully process the "Co-authored-by" on the second commit).

I'll close this for now, feel free to comment or reopen though.
