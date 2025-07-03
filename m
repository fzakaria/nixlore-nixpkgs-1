From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noseyparker: add shell completions and manpages
Date: Thu, 03 Jul 2025 10:22:16 +0000
Message-ID: <422012.c3031728181@nixpkgs.nixlore.dev>
In-Reply-To: <422012@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031728181
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422012`
Commit: `d661131db4ab4a43bedd8c41b9e24d4a2287cb6c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- noseyparker

---
### `aarch64-linux`

  :x: 1 package failed to build:

- noseyparker

---

Error logs: `aarch64-linux`

noseyparker
<pre>stderr=```
2025-07-03T10:22:02.679129Z ERROR noseyparker_cli::cmd_scan: Failed to clone https://github.com/praetorian-inc/noseyparker to /build/.tmpvuvgsD/datastore/clones/https/github.com/praetorian-inc/noseyparker: git execution failed
code=exit status: 127
stdout=```
```
stderr=```
```; skipping scan
Error: No inputs to scan
```
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    scan::git_url::git_binary_missing

test result: FAILED. 75 passed; 1 failed; 0 ignored; 0 measured; 8 filtered out; finished in 18.90s

error: test failed, to rerun pass `-p noseyparker-cli --test test_noseyparker`</pre>
