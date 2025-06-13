From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 104.1 -> 105.1
Date: Fri, 13 Jun 2025 13:50:30 +0000
Message-ID: <415706.c2970480483@nixpkgs.nixlore.dev>
In-Reply-To: <415706@nixpkgs.nixlore.dev>
References: <415706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415706#issuecomment-2970480483
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415706`
Commit: `79d0863377564c96cdb916bbf814c601e0761dcc`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nushell

  :white_check_mark: 4 packages built:

- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.polars
- nushellPlugins.query

---

Error logs: `aarch64-linux`

nushell
<pre>    plugins::stream::seq_big_stream
    plugins::stream::seq_describe_no_collect_succeeds_without_error
    plugins::stream::seq_produces_stream
    plugins::stream::seq_stream_collects_to_correct_list
    plugins::stream::sum_accepts_list_of_float
    plugins::stream::sum_accepts_list_of_int
    plugins::stream::sum_accepts_stream_of_float
    plugins::stream::sum_accepts_stream_of_int
    plugins::stream::sum_big_stream
    plugins::stress_internals::test_exit_before_hello_stdio
    plugins::stress_internals::test_exit_early_local_socket
    plugins::stress_internals::test_exit_early_stdio
    plugins::stress_internals::test_failing_local_socket_fallback
    plugins::stress_internals::test_local_socket
    plugins::stress_internals::test_stdio
    plugins::stress_internals::test_wrong_version

test result: FAILED. 1363 passed; 103 failed; 25 ignored; 0 measured; 4 filtered out; finished in 8.65s

error: test failed, to rerun pass `--test main`</pre>
