From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,rustc: 1.75.0 -> 1.76.0
Date: Thu, 22 Feb 2024 11:35:41 +0000
Message-ID: <289940.c1959267572@nixpkgs.nixlore.dev>
In-Reply-To: <289940@nixpkgs.nixlore.dev>
References: <289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289940#issuecomment-1959267572
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR LGTM, but the CI is broken, are we supposed to merge it as-is?

There's nothing we can do about OfBorg timing out a build halfway through (which is what's gone wrong with 3/4 of the OfBorg builds).  For the x86_64-linux failure, I've tested it locally.

Usually we test fd on x86_64-darwin before merging a Rust update, but nobody has done that yet.  (And we can't do it on OfBorg because OfBorg is not capable of building LLVM for Darwin before timing out, at all, so OfBorg isn't generally usable for Darwin on staging.)
