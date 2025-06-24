From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.0.1 -> 2.1.0
Date: Tue, 24 Jun 2025 00:00:08 +0000
Message-ID: <419408.c2998324711@nixpkgs.nixlore.dev>
In-Reply-To: <419408@nixpkgs.nixlore.dev>
References: <419408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419408#issuecomment-2998324711
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419408`
Commit: `f72a20d207e608be9b6ee3e7a4369d1589e1540f`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reaction

---
### `aarch64-linux`

  :x: 1 package failed to build:

- reaction

---

Error logs: `aarch64-linux`

reaction
<pre>
---- daemon::filter::tests::one_match_one_delayed_action stdout ----

thread 'daemon::filter::tests::one_match_one_delayed_action' panicked at src/daemon/filter/tests.rs:327:5:
assertion `left == right` failed: the output file contains the result of the action
  left: "a1 one\n"
 right: ""

failures:
    daemon::filter::tests::one_db_match_one_runtime_match_one_action
    daemon::filter::tests::one_match_one_action
    daemon::filter::tests::one_match_one_delayed_action
    daemon::filter::tests::three_matches_then_action_then_delayed_action
    daemon::filter::tests::trigger_matched_pattern
    daemon::filter::tests::trigger_unmatched_pattern

test result: FAILED. 43 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.42s

error: test failed, to rerun pass `--lib`</pre>
