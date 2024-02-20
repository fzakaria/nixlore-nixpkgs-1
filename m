From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor icu and init 74.2
Date: Tue, 20 Feb 2024 06:53:47 +0000
Message-ID: <289814.c1953587476@nixpkgs.nixlore.dev>
In-Reply-To: <289814@nixpkgs.nixlore.dev>
References: <289814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289814#issuecomment-1953587476
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was assuming too much context here.

This PR does two things: a well done zero-rebuild (now verified to be zero-rebuild) refactoring of old ICU versions; and addition of a package with version 74 which as of this PR has no dependent packages. The total rebuild amount is 1.

For such changes it is usually safe to target `master`. On the other hand, you do not claim having built it on macOS, we do claim ICU to have wide platform support, and on `master` ofBorg would check for anything unexpected while on `staging` it is more complicated. Not a deal-breaker when there are reasons to target `staging`, but a benefit of targeting `master` when it is otherwise fine.

So I ask if there is any reason not to retarget to `master` branch. 

If you do, please follow https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
