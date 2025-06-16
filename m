From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 2.0.5 -> 2.1.1
Date: Mon, 16 Jun 2025 22:25:16 +0000
Message-ID: <417087.c2978337516@nixpkgs.nixlore.dev>
In-Reply-To: <417087@nixpkgs.nixlore.dev>
References: <417087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417087#issuecomment-2978337516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417087`
Commit: `5b7f120650da263f593dee55dbfdf3dac8bf7d01`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mise
- usage

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mise
- usage

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

---

Error logs: `x86_64-darwin`

mise
<pre>
---- toolset::tool_version_list::tests::test_tool_version_list stdout ----

thread 'toolset::tool_version_list::tests::test_tool_version_list' panicked at /private/tmp/nix-build-rustc-1.86.0.drv-0/rustc-1.86.0-src/library/std/src/sync/lazy_lock.rs:209:19:
Once instance has previously been poisoned

failures:
    task::task_script_parser::tests::test_task_nested_template
    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::tests::test_from_path
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 193 passed; 8 failed; 0 ignored; 0 measured; 3 filtered out; finished in 1.07s

error: test failed, to rerun pass `--bin mise`</pre>

---

Error logs: `aarch64-darwin`

mise
<pre>
thread 'toolset::tool_version_list::tests::test_tool_version_list' panicked at /private/tmp/nix-build-rustc-1.86.0.drv-0/rustc-1.86.0-src/library/std/src/sync/lazy_lock.rs:209:19:
Once instance has previously been poisoned

failures:
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache
    task::task_script_parser::tests::test_task_nested_template
    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::tests::test_from_path
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 193 passed; 10 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.67s

error: test failed, to rerun pass `--bin mise`</pre>
