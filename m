From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socklog: 2.1.0 -> 2.1.1
Date: Sun, 08 Jun 2025 10:52:11 +0000
Message-ID: <414979.c2953930711@nixpkgs.nixlore.dev>
In-Reply-To: <414979@nixpkgs.nixlore.dev>
References: <414979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414979#issuecomment-2953930711
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414979`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/15517648295

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- socklog
- socklog.doc
- socklog.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- socklog
- socklog.doc
- socklog.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- socklog
- socklog.doc
- socklog.man

---

Error logs: `x86_64-darwin`

socklog
<pre>   28 |   byte_copy((char *)&sa.sin_addr, 4, ip);
      |            ^
2 warnings generated.
./load check-socklog-inet unix.a byte.a `cat socket.lib`
ld: warning: option -s is obsolete and being ignored
./check-local socklog socklog-check socklog-conf tryto uncat
Checking socklog...
listening on socklog.check.socket, starting.
foo
0
socklog: fatal: bind(): permission denied
fatal: unable to bind socket: permission denied
/private/tmp/nix-build-socklog-2.1.1.drv-0/admin/socklog-2.1.1/compile/socklog.check: line 18: kill: (9460) - No such process
0
U: foo
U: bar
U: baz
0
socklog failed.
make: *** [Makefile:6: check] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- socklog
- socklog.doc
- socklog.man

---

Error logs: `aarch64-darwin`

socklog
<pre>   28 |   byte_copy((char *)&sa.sin_addr, 4, ip);
      |            ^
2 warnings generated.
./load check-socklog-inet unix.a byte.a `cat socket.lib`
ld: warning: option -s is obsolete and being ignored
./check-local socklog socklog-check socklog-conf tryto uncat
Checking socklog...
listening on socklog.check.socket, starting.
foo
0
socklog: fatal: bind(): permission denied
fatal: unable to bind socket: permission denied
/private/tmp/nix-build-socklog-2.1.1.drv-0/admin/socklog-2.1.1/compile/socklog.check: line 18: kill: (6719) - No such process
0
U: foo
U: bar
U: baz
0
socklog failed.
make: *** [Makefile:6: check] Error 1</pre>
