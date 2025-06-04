From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: work around com.apple.provenance xattr
Date: Wed, 04 Jun 2025 12:27:53 +0000
Message-ID: <413450.c2939850390@nixpkgs.nixlore.dev>
In-Reply-To: <413450@nixpkgs.nixlore.dev>
References: <413450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413450#issuecomment-2939850390
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is also necessary for `ghc902Binary` which has been introduced in the current `haskell-updates` rotation.
