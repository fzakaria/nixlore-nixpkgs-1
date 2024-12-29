From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sun, 29 Dec 2024 19:36:20 +0000
Message-ID: <367229.c2564820841@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2564820841
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering the scope of 3.7.1 -> 4, would it make sense to keep 3.7.1 around until a (couple?) 4.x.x fixing possible regressions?

I'm personally opposed to maintaining two versions. It requires extra effort that I'm not convinced is worth it in this case. I've been using fish from git for many months, including now this PR. Besides a few intended behavior changes by upstream it's a drop in replacement.

If you're concerned about issues, I'd encourage trying this version and providing feedback upstream.

When 4.0 final is released I'd like to move it into unstable. We clearly won't backport this to stable.
