From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Sat, 15 Feb 2025 15:50:06 +0000
Message-ID: <275304.c2660979001@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2660979001
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bgamari changed the title ~~GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic~~ GHC 9.6, 9.8, 9.10 TemplateHaskell doesn't work in pkgsStatic

Was this just as a reaction to https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2451329337 or did you intentionally take 9.12 out of this, because it should do better?

We currently still get the same error for `pkgsStatic.haskell.packages.ghc912.th-orphans`:
```
       > <no location info>: error:
       >     Couldn't find a target code interpreter. Try with -fexternal-interpreter
```
Thus, changing back to "GHC >= 9.6".

If there is anything that was changed about this in 9.12, please let us know.
