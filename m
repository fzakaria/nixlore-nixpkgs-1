From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Mon, 01 Sep 2025 20:41:01 +0000
Message-ID: <422342.c3243227333@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3243227333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to clarify the state of this PR.

Currently, `haskell.compiler.ghcjs` is broken for me on `master`. https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3074268008 mentions that this has been the case for a while already.

`pkgsCross.ghcjs` might not be a suitable replacement, yet. It would be great if this could be improved upon in the future.

Anyone who currently depends on `haskell.compiler.ghcjs` is forced to use an older nixpkgs right now anyway. Thus, dropping it right now, would not make things worse.

We should certainly keep the discussion around `pkgsCross.ghcjs` separated, because it seems to be orthogonal to this PR.

Is there any way forward here, where it makes sense to **not** do this PR now? https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3097146640 mentions bootstrapping ghcjs with something later than GHC 8.10.7. Has this been tried by anyone? Or more specifically: What's the reason that ghcjs still uses GHC 8.10.7 in the first place?

TLDR: My conclusion so far: Let's get this over with.
