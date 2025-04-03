From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc96{3,4}: fix builds on aarch64-linux
Date: Thu, 03 Apr 2025 09:27:51 +0000
Message-ID: <390688.c2775061286@nixpkgs.nixlore.dev>
In-Reply-To: <390688@nixpkgs.nixlore.dev>
References: <390688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390688#issuecomment-2775061286
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine to fix, but I'd prefer to just pick the [upstream patch](https://gitlab.haskell.org/ghc/ghc/-/commit/1e48c43483693398001bfb0ae644a3558bf6a9f3).
