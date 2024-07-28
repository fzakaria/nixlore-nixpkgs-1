From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix compiling with llvm
Date: Sun, 28 Jul 2024 14:54:41 +0000
Message-ID: <329823.r2203513389@nixpkgs.nixlore.dev>
In-Reply-To: <329823@nixpkgs.nixlore.dev>
References: <329823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329823#pullrequestreview-2203513389
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@rosscomputerguy, how do you decide between testing `stdenv.cc.isClang` and `stdenv.targetPlatform.useLLVM or false`? Both show up in this PR, and I'd like to build my heuristic for which one to use where.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
