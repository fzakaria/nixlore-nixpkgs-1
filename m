From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: work around com.apple.provenance xattr
Date: Wed, 04 Jun 2025 22:57:04 +0000
Message-ID: <413450.c2941850505@nixpkgs.nixlore.dev>
In-Reply-To: <413450@nixpkgs.nixlore.dev>
References: <413450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413450#issuecomment-2941850505
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can update it for `ghc902Binary`. Should I retarget to `haskell-updates`?

Given that it's a rebuild unless we write this in a more clunky way, not a good idea at the moment. I can just port the change into a second PR for haskell-updates (the rebuild for 9.0.2 is small by comparison).
