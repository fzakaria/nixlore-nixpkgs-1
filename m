From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Mon, 01 Sep 2025 23:02:52 +0000
Message-ID: <422342.c3243359617@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3243359617
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Anyone who currently depends on `haskell.compiler.ghc.js` is forced to use an older nixpkgs right now anyway. Thus, dropping it right now, would not make things worse.

Agree.

> Is there any way forward here, where it makes sense to **not** do this PR now? https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3097146640 mentions bootstrapping ghcjs with something later than GHC 8.10.7. Has this been tried by anyone? Or more specifically: What's the reason that ghcjs still uses GHC 8.10.7 in the first place?

ghcjs is a fork of ghc which mirrored ghc versioning until 8.10.7 but then got abandoned. We could in theory try to build ghcjs with a newer ghc but I don't see the point.
