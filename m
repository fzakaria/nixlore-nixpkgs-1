From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.169.2 -> 0.169.3
Date: Tue, 21 Jan 2025 21:34:46 +0000
Message-ID: <375618.c2605785984@nixpkgs.nixlore.dev>
In-Reply-To: <375618@nixpkgs.nixlore.dev>
References: <375618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375618#issuecomment-2605785984
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one test failed for me but maybe it's only on my side.

x86_64-linux

```
zed-editor> failures:
zed-editor>
zed-editor> ---- zed::open_listener::tests::test_open_workspace_with_directory stdout ----
zed-editor> [2025-01-21T21:32:10Z ERROR client::telemetry] Failed to load /etc/os-release, /usr/lib/os-release
zed-editor> [2025-01-21T21:32:10Z ERROR client] Os { code: 2, kind: NotFound, message: "No such file or directory" }
zed-editor> thread 'zed::open_listener::tests::test_open_workspace_with_directory' panicked at /build/source/crates/sqlez/src/thread_safe_connection.rs:194:17:
zed-editor> Initialize query failed to execute: PRAGMA foreign_keys = TRUE;
zed-editor> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
zed-editor>
zed-editor>
zed-editor> failures:
zed-editor>     zed::open_listener::tests::test_open_workspace_with_directory
zed-editor>
zed-editor> test result: FAILED. 19 passed; 1 failed; 0 ignored; 0 measured; 2 filtered out; finished in 0.93s
zed-editor>
zed-editor> error: test failed, to rerun pass `--bin zed`
```
