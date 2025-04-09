From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc984: self-bootstrap on aarch64 musl
Date: Wed, 09 Apr 2025 10:26:00 +0000
Message-ID: <395724.c2789192094@nixpkgs.nixlore.dev>
In-Reply-To: <395724@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724#issuecomment-2789192094
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bootstrapping GHC is quite fragile (e.g. some weird RTS stuff needs to match), so everything not tested/supported by upstream may break even between minor versions (we've experienced this with self bootstrapping in the past).

Given this, I've dropped it from 9.8.1–9.8.3 where it didn't build, and left it just for 9.8.4.  Still aarch64 musl only for now, but I'm happy to investigate building 9.8.4 with the 9.8.4 bindist where possible as follow-up after this PR is merged.
