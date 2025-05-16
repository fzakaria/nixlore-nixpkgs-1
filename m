From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] haskellPackages: Stackage 23.19 -> 23.21
Date: Fri, 16 May 2025 13:19:53 +0000
Message-ID: <404362.c2886708398@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362#issuecomment-2886708398
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya Any specific reason you merged staging into haskell-updates? We intentionally don't do that usually since it means that haskell-updates becomes a second staging-next as we loose all cache sharing with master. For this merge it did not matter since we had already finished testing it.

For the next one, though, we effectively need to wait on the next staging-next iteration (which may be a while with branch-off, I guess?) in order to not overly burden Hydra. Unfortunately reverting merges also doesn't really work for our branch (afaik at least).
