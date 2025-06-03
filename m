From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc*Binary: work around com.apple.provenance xattr
Date: Tue, 03 Jun 2025 09:58:47 +0000
Message-ID: <413450.c2934453827@nixpkgs.nixlore.dev>
In-Reply-To: <413450@nixpkgs.nixlore.dev>
References: <413450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413450#issuecomment-2934453827
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this an issue in the source built GHCs as well? I remember we *have* to give it XATTR there for some reason, so this would be worrying.
