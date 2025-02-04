From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler: unify logic determining whether NCG is available
Date: Tue, 04 Feb 2025 21:04:40 +0000
Message-ID: <379365.c2635073365@nixpkgs.nixlore.dev>
In-Reply-To: <379365@nixpkgs.nixlore.dev>
References: <379365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379365#issuecomment-2635073365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we no longer want the darwin bit in `(stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)` ?

Exactly, this was an incorrect assumption originally: https://github.com/nixOS/nixpkgs/commit/59ee0816630b71989d4f4f5ba88ce199456b5349.
