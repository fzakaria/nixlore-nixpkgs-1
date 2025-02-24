From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: init at 0.4.0
Date: Mon, 24 Feb 2025 19:57:50 +0000
Message-ID: <384848.c2679510039@nixpkgs.nixlore.dev>
In-Reply-To: <384848@nixpkgs.nixlore.dev>
References: <384848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384848#issuecomment-2679510039
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/air-c4b67eacb3f7daf0)

running 6 tests
test commands::format::test::default_options ... FAILED
test commands::format::test::test_default_exclude_patterns_with_explicit_format_file_request ... FAILED
test commands::format::test::test_default_exclude_patterns ... FAILED
test commands::format::test::test_default_exclude_patterns_with_explicit_format_folder_request ... FAILED
test commands::format::test::test_modified_exclude_patterns ... FAILED
test commands::format::test::test_check_returns_cleanly_for_multiline_strings_with_crlf_line_endings ... ok

failures:

---- commands::format::test::default_options stdout ----
thread 'commands::format::test::default_options' panicked at crates/air/src/logging.rs:37:10:
Should be able to set the global subscriber exactly once.: SetGlobalDefaultError("a global default trace dispatcher has already been set")

---- commands::format::test::test_default_exclude_patterns_with_explicit_format_file_request stdout ----
thread 'commands::format::test::test_default_exclude_patterns_with_explicit_format_file_request' panicked at crates/air/src/logging.rs:37:10:
Should be able to set the global subscriber exactly once.: SetGlobalDefaultError("a global default trace dispatcher has already been set")

---- commands::format::test::test_default_exclude_patterns stdout ----
thread 'commands::format::test::test_default_exclude_patterns' panicked at crates/air/src/logging.rs:37:10:
Should be able to set the global subscriber exactly once.: SetGlobalDefaultError("a global default trace dispatcher has already been set")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- commands::format::test::test_default_exclude_patterns_with_explicit_format_folder_request stdout ----
thread 'commands::format::test::test_default_exclude_patterns_with_explicit_format_folder_request' panicked at crates/air/src/logging.rs:37:10:
Should be able to set the global subscriber exactly once.: SetGlobalDefaultError("a global default trace dispatcher has already been set")

---- commands::format::test::test_modified_exclude_patterns stdout ----
thread 'commands::format::test::test_modified_exclude_patterns' panicked at crates/air/src/logging.rs:37:10:
Should be able to set the global subscriber exactly once.: SetGlobalDefaultError("a global default trace dispatcher has already been set")


failures:
    commands::format::test::default_options
    commands::format::test::test_default_exclude_patterns
    commands::format::test::test_default_exclude_patterns_with_explicit_format_file_request
    commands::format::test::test_default_exclude_patterns_with_explicit_format_folder_request
    commands::format::test::test_modified_exclude_patterns
```
