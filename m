From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskell.packages.ghc912.jailbreak-cabal
Date: Thu, 09 Jan 2025 11:56:00 +0000
Message-ID: <369161.c2579973869@nixpkgs.nixlore.dev>
In-Reply-To: <369161@nixpkgs.nixlore.dev>
References: <369161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369161#issuecomment-2579973869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, cabal-install is managed independently from the Cabal library which is bundled with GHC. Nevertheless, both the `jailbreak-cabal` and the `cabal-install` update are part of #371501.
