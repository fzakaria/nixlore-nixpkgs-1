From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 19:48:09 +0000
Message-ID: <265964.c1799789463@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1799789463
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `lib.fileset.maybe ./generated.o` -> Not bad imo, though it doesn't match Haskell's `maybe`

- We don't have Haskell's `Maybe` in the first place. `nullOr` might feel similar but is very very different (in the context of a standard library).
- `maybe` is kinda bad, for reasons that point-free is bad.

So I wouldn't be too concerned about this name in general, but I don't think it's specific enough.


> * `lib.fileset.tryFrom ./generated.o`

Still doesn't say what's tried.

My favorite from your list is `maybeMissing`.

What about `whenExists`?
