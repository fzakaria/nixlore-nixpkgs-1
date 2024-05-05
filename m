From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: port all make/native-bignum GHCs to common expr
Date: Sun, 05 May 2024 16:04:17 +0000
Message-ID: <308776.c2094861860@nixpkgs.nixlore.dev>
In-Reply-To: <308776@nixpkgs.nixlore.dev>
References: <308776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308776#issuecomment-2094861860
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workflow so far has been to `git diff` the changes and then `patch` them onto all the other versions, but this will indeed make changes much less tedious to make, especially when there are several for different commits and they need to be `git add -p` for every file). I'm looking forward to rebasing.

It's a bit unfortunate that this still had to be done despite the deprecation of Make-based builds, but who knows how long Nixpkgs will continue to have these not-so-new versions of GHC.
