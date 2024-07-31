From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.145.1 -> 0.146.3
Date: Wed, 31 Jul 2024 20:54:10 +0000
Message-ID: <331354.c2261444553@nixpkgs.nixlore.dev>
In-Reply-To: <331354@nixpkgs.nixlore.dev>
References: <331354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331354#issuecomment-2261444553
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/96hi983c9qp54svjba3lkx9wbdbwszls-zed-0.146.3.drv' failed with exit code 101;
       last 10 log lines:
       > assertion failed: window_is_edited(window, cx)
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     zed::tests::test_window_edit_state_restoring_enabled
       >
       > test result: FAILED. 21 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.72s
       >
       > error: test failed, to rerun pass `--bin zed`
       For full logs, run 'nix log /nix/store/96hi983c9qp54svjba3lkx9wbdbwszls-zed-0.146.3.drv'
```

```
---- zed::tests::test_window_edit_state_restoring_enabled stdout ----
[2024-07-31T20:52:37Z ERROR client] Custom { kind: NotFound, error: PathError { path: "/homeless-shelter/.local/share/zed/logs/.tmpsgVt2m", err: Os { code: 2, kind: NotFound, message: "No such file or directory" } } }
[2024-07-31T20:52:37Z ERROR theme] theme not found: One Light
[2024-07-31T20:52:37Z ERROR theme] theme not found: One Light
[2024-07-31T20:52:37Z ERROR workspace] No path or contents found for buffer
[2024-07-31T20:52:37Z ERROR gpui] window not found
thread 'zed::tests::test_window_edit_state_restoring_enabled' panicked at crates/zed/src/zed.rs:1534:9:
assertion failed: window_is_edited(window, cx)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
