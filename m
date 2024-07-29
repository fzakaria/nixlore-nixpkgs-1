From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Mon, 29 Jul 2024 09:07:00 +0000
Message-ID: <330563.c2255397503@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2255397503
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What we could do however is enforce it for new files and files that passed the check before, similar to the recently introduced formatting check.

Yes, I'm refactoring the checker, and it should filter new type of messages and messages popping up on changed lines. Currently, if you turn it on, more files will skip checking, which is not conducive to our goal of removing unused variables.
