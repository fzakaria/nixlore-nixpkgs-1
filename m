From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8107Binary: add missing #! patch
Date: Sun, 17 Dec 2023 23:29:14 +0000
Message-ID: <273879.c1859322397@nixpkgs.nixlore.dev>
In-Reply-To: <273879@nixpkgs.nixlore.dev>
References: <273879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273879#issuecomment-1859322397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect this problem also affects `ghc8102Binary` and `ghc924Binary` (some of the time). If you like feel free to add those changes.

Due to the high amount of rebuilds, [please rebase on `staging`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).
