From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.129.2 -> 0.130.6
Date: Thu, 11 Apr 2024 15:40:14 +0000
Message-ID: <303233.c2049988546@nixpkgs.nixlore.dev>
In-Reply-To: <303233@nixpkgs.nixlore.dev>
References: <303233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2049988546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> failures:
> 
> ---- zed::tests::test_disabled_keymap_binding stdout ----
> thread 'zed::tests::test_disabled_keymap_binding' panicked at crates/zed/src/zed.rs:664:48:
> called `Result::unwrap()` on an `Err` value: Invalid keystroke `cmd-k`
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
> 
> failures:
>     zed::tests::test_disabled_keymap_binding
> 
> test result: FAILED. 17 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 3.34s
> ```

Should we skip this test on Linux ?
