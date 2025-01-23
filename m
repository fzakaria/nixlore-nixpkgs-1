From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: texmath
Date: Thu, 23 Jan 2025 12:29:14 +0000
Message-ID: <375884.c2609687628@nixpkgs.nixlore.dev>
In-Reply-To: <375884@nixpkgs.nixlore.dev>
References: <375884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375884#issuecomment-2609687628
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the culprit I think: 5dfa2d6f55793aa9a2b397a4215e1e4e9037c934

It bumped texmath to 0.12.8.12 but it depends on typst-symbols 0.1.7: https://github.com/jgm/texmath/blob/e8b92aa926e34d43a0e39deac7e443f0a31eea25/texmath.cabal#L83

I can see if I can suggest a fix.
