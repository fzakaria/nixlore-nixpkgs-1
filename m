From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qsv: 0.131.1 -> 0.138.0, build simplification
Date: Sun, 17 Nov 2024 20:10:16 +0000
Message-ID: <356504.c2481520454@nixpkgs.nixlore.dev>
In-Reply-To: <356504@nixpkgs.nixlore.dev>
References: <356504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356504#issuecomment-2481520454
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this test error on darwin:
```
failures:

---- test_clipboard::clipboard_success stdout ----
thread 'test_clipboard::clipboard_success' panicked at tests/test_clipboard.rs:22:42:
called `Result::unwrap()` on an `Err` value: ClipboardNotSupported - "The selected clipboard is not supported with the current system configuration."
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
