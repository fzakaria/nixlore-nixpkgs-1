From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 27 Jun 2025 00:03:53 +0000
Message-ID: <361923.c3010755232@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#issuecomment-3010755232
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 361923`

Logs: https://github.com/timon-schelling/run-nixpkgs-review/actions/runs/15914872379

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- qcp

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- qcp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qcp

---

Error logs: `x86_64-darwin`

qcp
<pre>

failures:
    control::channel::test::happy_path
    os::unix::test::test_buffers_gigantic_err
    os::unix::test::test_buffers_small_ok
    os::windows::test::test_buffers_gigantic_err
    os::windows::test::test_buffers_small_ok
    session::put::test::write_fail_dest_dir_missing
    session::put::test::write_fail_io_error
    session::put::test::write_fail_permissions
    util::socket::test::bind_ipv6
    util::socket::test::bind_range
    util::socket::test::set_socket_bufsize_direct
    util::socket::test::set_udp_buffer_sizes_large_fails
    util::socket::test::set_udp_buffer_sizes_small_succeeds

test result: FAILED. 173 passed; 13 failed; 1 ignored; 0 measured; 7 filtered out; finished in 0.95s

error: test failed, to rerun pass `-p qcp --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- qcp

---

Error logs: `aarch64-darwin`

qcp
<pre>

failures:
    control::channel::test::happy_path
    os::unix::test::test_buffers_gigantic_err
    os::unix::test::test_buffers_small_ok
    os::windows::test::test_buffers_gigantic_err
    os::windows::test::test_buffers_small_ok
    session::put::test::write_fail_dest_dir_missing
    session::put::test::write_fail_io_error
    session::put::test::write_fail_permissions
    util::socket::test::bind_ipv6
    util::socket::test::bind_range
    util::socket::test::set_socket_bufsize_direct
    util::socket::test::set_udp_buffer_sizes_large_fails
    util::socket::test::set_udp_buffer_sizes_small_succeeds

test result: FAILED. 173 passed; 13 failed; 1 ignored; 0 measured; 7 filtered out; finished in 0.65s

error: test failed, to rerun pass `-p qcp --lib`</pre>
