From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Wed, 09 Jul 2025 19:29:18 +0000
Message-ID: <423662.c3053765961@nixpkgs.nixlore.dev>
In-Reply-To: <423662@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3053765961
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423662`
Commit: `7e6431796fe0d83ed401a6c87c84485cf6d8be4a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- television

---

Error logs: `x86_64-linux`

television
<pre>---- tv_ctrl_c stdout ----

thread 'tv_ctrl_c' panicked at tests/common/mod.rs:125:60:
called `Result::unwrap()` on an `Err` value: Unable to spawn /build/source/./target/debug/tv because it does not exist

failures:
    test_channel_diff
    test_channel_dirs
    test_channel_env
    test_channel_files
    test_channel_git_branch
    test_channel_git_log
    test_channel_git_reflog
    test_channel_text
    tv_ctrl_c

test result: FAILED. 0 passed; 9 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: test failed, to rerun pass `--test channels`</pre>
