From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Use --hash-unit-ids when supported
Date: Tue, 08 Apr 2025 16:51:47 +0000
Message-ID: <391889.c2787089324@nixpkgs.nixlore.dev>
In-Reply-To: <391889@nixpkgs.nixlore.dev>
References: <391889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391889#issuecomment-2787089324
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Now that https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13444 has landed, hash-unit-ids will be the default when you use the `release` flavour in 9.14.

I updated the patch to always enable it for supported versions. Can you take it from here?
