From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.129.2 -> 0.130.6
Date: Wed, 10 Apr 2024 23:05:15 +0000
Message-ID: <303233.c2048574416@nixpkgs.nixlore.dev>
In-Reply-To: <303233@nixpkgs.nixlore.dev>
References: <303233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2048574416
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> called `Result::unwrap()` on an `Err` value: Invalid keystroke `cmd-k`
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>
>
> failures:
>     zed::tests::test_disabled_keymap_binding
>
> test result: FAILED. 17 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.29s

Yeah I imagine that'd fail on Linux
