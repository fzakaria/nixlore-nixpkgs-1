From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] mongodb-6_0: 6.0.17 -> 6.0.23
Date: Sun, 01 Jun 2025 11:54:33 +0000
Message-ID: <412014.c2927105285@nixpkgs.nixlore.dev>
In-Reply-To: <412014@nixpkgs.nixlore.dev>
References: <412014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412014#issuecomment-2927105285
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412014`
Commit: `27d29a541b0b954afb5bbd7ccb11a7d9296aa460`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mongodb-6_0

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mongodb-6_0

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- mongodb-6_0

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mongodb-6_0

---

Error logs: `x86_64-darwin`

mongodb-6_0
<pre>Checking for C++ library boost_log-mt... no
Checking for C++ library boost_log... yes
Checking for C library rt... no
Checking for C library dl... yes
Checking for C++ header file execinfo.h... yes
Checking whether backtrace is declared... yes
Checking whether backtrace_symbols is declared... yes
Checking whether backtrace_symbols_fd is declared... yes
Checking for C library pcap... yes
Checking for sasl_version_info(0, 0, 0, 0, 0, 0) in C library sasl2... yes
Checking if std::atomic<int64_t> works... yes
Checking if std::atomic<uint64_t> works... yes
Checking if std::atomic<int32_t> works... yes
Checking if std::atomic<uint32_t> works... yes
Checking for extended alignment 64 for concurrency types... yes
Checking for mongoc_get_major_version() in C library mongoc-1.0... no
Checking for curl_global_init(0) in C library curl... yes
TypeError: '>' not supported between instances of 'int' and 'NoneType':
  File "/private/tmp/nix-build-mongodb-6.0.23.drv-0/source/SConstruct", line 4754:
    and env.GetOption('num_jobs') > cpu_count):</pre>

---

Error logs: `aarch64-darwin`

mongodb-6_0
<pre>Checking for C++ library boost_log... yes
Checking for C library rt... no
Checking for C library dl... yes
Checking for C++ header file execinfo.h... yes
Checking whether backtrace is declared... yes
Checking whether backtrace_symbols is declared... yes
Checking whether backtrace_symbols_fd is declared... yes
Checking for C library pcap... yes
Checking for sasl_version_info(0, 0, 0, 0, 0, 0) in C library sasl2... yes
Checking if std::atomic<int64_t> works... yes
Checking if std::atomic<uint64_t> works... yes
Checking if std::atomic<int32_t> works... yes
Checking if std::atomic<uint32_t> works... yes
Checking for extended alignment 64 for concurrency types... yes
Checking for mongoc_get_major_version() in C library mongoc-1.0... no
Checking for curl_global_init(0) in C library curl... yes
Checking if C compiler supports -moutline-atomics... yes
TypeError: '>' not supported between instances of 'int' and 'NoneType':
  File "/private/tmp/nix-build-mongodb-6.0.23.drv-0/source/SConstruct", line 4754:
    and env.GetOption('num_jobs') > cpu_count):</pre>

---

darwin seems to be already broken anyway.
