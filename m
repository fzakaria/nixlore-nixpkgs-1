From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manix: 0.7.1 -> 0.8.0
Date: Sun, 28 Jan 2024 06:42:48 +0000
Message-ID: <280617.r1847413422@nixpkgs.nixlore.dev>
In-Reply-To: <280617@nixpkgs.nixlore.dev>
References: <280617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280617#pullrequestreview-1847413422
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is great! The package builds fine on top of current master.

However, when I try the executable, I got an error:
```console
$ ~/result/bin/manix mergeAttrs
Building Nixpkgs comments cache...
thread '<unnamed>' panicked at src/comments_docsource.rs:194:60:
called `Result::unwrap()` on an `Err` value: UnexpectedWanted(TOKEN_AT, 220..221, [TOKEN_L_PAREN, TOKEN_REC, TOKEN_L_BRACE, TOKEN_L_BRACK, TOKEN_STRING_START, TOKEN_IDENT])
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Is this a packaging issue or a manix issue? Or maybe I am using it wrong?

Reviewed-by: bryango <bryango@users.noreply.github.com>
