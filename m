From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socklog: 2.1.0 -> 2.1.1
Date: Mon, 09 Jun 2025 19:34:00 +0000
Message-ID: <415389.c2956777384@nixpkgs.nixlore.dev>
In-Reply-To: <415389@nixpkgs.nixlore.dev>
References: <415389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415389#issuecomment-2956777384
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#415389](https://github.com/NixOS/nixpkgs/pull/415389)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415389 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15542831027

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415389-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8lg3lxdabadhjdizpzb266xf04qvrpqg-socklog-2.1.1 \
  /nix/store/8pk7s36fi25wl04xl1hxpdxq6fjpl208-socklog-2.1.1-doc \
  /nix/store/qfmc916gridx5psyy0hqg1c7kwnn4c57-socklog-2.1.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-415389-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fwqznkk9jr9v43qqsqm8imapd1lv6lja-socklog-2.1.1 \
  /nix/store/h0ggb76m46vacgb97rznpjzzn0ciayqg-socklog-2.1.1-doc \
  /nix/store/8hm0x77hscd48hcv99yrjmyzcm49q6hj-socklog-2.1.1-man
```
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
/private/tmp/nix-build-socklog-2.1.1.drv-0/admin/socklog-2.1.1/compile/socklog.check: line 18: kill: (10229) - No such process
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
/private/tmp/nix-build-socklog-2.1.1.drv-0/admin/socklog-2.1.1/compile/socklog.check: line 18: kill: (6255) - No such process
0
U: foo
U: bar
U: baz
0
socklog failed.
make: *** [Makefile:6: check] Error 1</pre>
