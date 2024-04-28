From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sun, 28 Apr 2024 23:22:30 +0000
Message-ID: <292468.c2081695518@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081695518
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this kind of thing what we have CI for?

This can be mildly acceptable for `editorconfig`, but LSP? It is many orders of magnitude bigger.

Being clearer: it is acceptable to install `editorconfig` locally, but LSP is more complicated. CI-side can possibly do more things - like building things on Darwin.

This is like a Rust novice struggling with the borrow checker, with the additional load of sending the code remotely to OfBorg.

> could you clarify why you think a new keyword & corresponding language feature would be needed?

The drawbacks of `with` surpasses its slim benefits of squeezing some bytes. A new language construct, let it be a keyword, an operator or whatever, is what be need.
Not a "let the CI do the checks" thing.

About this:

https://github.com/NixOS/rfcs/pull/110
