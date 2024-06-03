From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pkgsMusl.ghc for static linking
Date: Mon, 03 Jun 2024 10:17:45 +0000
Message-ID: <316850.c2144824536@nixpkgs.nixlore.dev>
In-Reply-To: <316850@nixpkgs.nixlore.dev>
References: <316850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316850#issuecomment-2144824536
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.haskell.org/ghc/ghc/-/issues/21567

This looks relevant.

In which case this would be the fix:

https://gitlab.haskell.org/ghc/ghc/-/merge_requests/8244/diffs

Will try with this patch:
https://gitlab.haskell.org/ghc/ghc/-/commit/02d1633466733f154753753c8d9e94062d334b1a.diff

EDIT:
Nope that patch is already in that ghc version, that mustn't have been it.
