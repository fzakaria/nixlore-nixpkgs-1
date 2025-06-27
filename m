From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.3.16 -> 3.3.17
Date: Fri, 27 Jun 2025 12:50:21 +0000
Message-ID: <420517.c3012977291@nixpkgs.nixlore.dev>
In-Reply-To: <420517@nixpkgs.nixlore.dev>
References: <420517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420517#issuecomment-3012977291
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420517`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15926491644

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- agate

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- agate

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- agate

---

Error logs: `x86_64-darwin`

agate
<pre>test vhosts::example_com ... ok
test vhosts::example_org ... ok

failures:

---- directory_listing::with_preamble stdout ----
log: [2025-06-27T12:49:57Z DEBUG agate::certificates] certs loaded for [""]
log: [2025-06-27T12:49:57Z INFO  agate] Started listener on 127.0.0.1:1968

thread 'directory_listing::with_preamble' panicked at tests/tests.rs:634:14:
could not get page: "Failed to establish tcp connection: Operation not permitted (os error 1)"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    directory_listing::with_preamble

test result: FAILED. 31 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.23s

error: test failed, to rerun pass `--test tests`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- agate
