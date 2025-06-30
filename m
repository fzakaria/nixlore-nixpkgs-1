From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] apko: 0.27.9 -> 0.29.1
Date: Mon, 30 Jun 2025 16:49:09 +0000
Message-ID: <421282.c3019964123@nixpkgs.nixlore.dev>
In-Reply-To: <421282@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282#issuecomment-3019964123
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421282`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/15978652460

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apko

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- apko

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- apko

---

Error logs: `x86_64-darwin`

apko
<pre>2025/06/30 16:48:44 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:48:44 INFO installing replayout (1.0.0-r0)
2025/06/30 16:48:44 INFO Building 1 layers with budget 2
2025/06/30 16:48:44 INFO   layer[0]:
2025/06/30 16:48:44 INFO     - pretend-baselayout=1.0.0-r0
2025/06/30 16:48:44 INFO     - replayout=1.0.0-r0
2025/06/30 16:48:44 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:48:44 INFO installing replayout (1.0.0-r0)
2025/06/30 16:48:44 WARN /etc/group is missing
2025/06/30 16:48:44 WARN /etc/group is missing
2025/06/30 16:48:44 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:48:44 INFO installing replayout (1.0.0-r0)
2025/06/30 16:48:44 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:48:44 INFO installing replayout (1.0.0-r0)
2025/06/30 16:48:44 WARN The lock file does not contain checksum of the config. Please regenerate.
--- FAIL: TestAuth_good (0.00s)
    build_test.go:206: initializing apk: failed to initialize apk keyring: failed to fetch apk key: Get "http://127.0.0.1:50548/melange.rsa.pub": unable to write to cache file: unexpected EOF
FAIL
FAIL	chainguard.dev/apko/pkg/build	0.061s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- apko

---

Error logs: `aarch64-darwin`

apko
<pre>2025/06/30 16:47:55 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:47:55 INFO installing replayout (1.0.0-r0)
2025/06/30 16:47:55 INFO Building 1 layers with budget 2
2025/06/30 16:47:55 INFO   layer[0]:
2025/06/30 16:47:55 INFO     - pretend-baselayout=1.0.0-r0
2025/06/30 16:47:55 INFO     - replayout=1.0.0-r0
2025/06/30 16:47:55 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:47:55 INFO installing replayout (1.0.0-r0)
2025/06/30 16:47:55 WARN /etc/group is missing
2025/06/30 16:47:55 WARN /etc/group is missing
2025/06/30 16:47:55 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:47:55 INFO installing replayout (1.0.0-r0)
2025/06/30 16:47:55 INFO installing pretend-baselayout (1.0.0-r0)
2025/06/30 16:47:55 INFO installing replayout (1.0.0-r0)
2025/06/30 16:47:55 WARN The lock file does not contain checksum of the config. Please regenerate.
--- FAIL: TestAuth_good (0.00s)
    build_test.go:206: initializing apk: failed to initialize apk keyring: failed to fetch apk key: Get "http://127.0.0.1:50559/melange.rsa.pub": unable to write to cache file: unexpected EOF
FAIL
FAIL	chainguard.dev/apko/pkg/build	0.059s
FAIL</pre>
