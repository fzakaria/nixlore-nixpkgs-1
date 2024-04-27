From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc{9{6,8},HEAD}: use patched ghcSrc across all involved derivations
Date: Sat, 27 Apr 2024 13:02:08 +0000
Message-ID: <304652.c2080607029@nixpkgs.nixlore.dev>
In-Reply-To: <304652@nixpkgs.nixlore.dev>
References: <304652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304652#issuecomment-2080607029
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the `patchedSrc` attribute since it's redundant (i.e. it's the same as `src`). Overriding instructions in the commit message have been adjusted accordingly.

Going to merge now, so that it is batched with the set rebuild that we have to do anyways.
