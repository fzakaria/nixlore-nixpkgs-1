From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbill: fix build
Date: Tue, 03 Jun 2025 03:20:08 +0000
Message-ID: <413441.c2933242936@nixpkgs.nixlore.dev>
In-Reply-To: <413441@nixpkgs.nixlore.dev>
References: <413441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413441#issuecomment-2933242936
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413441`
Commit: `f2617f29170f8391a4a809a2d78817fcb2954fe9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xbill

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xbill

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- xbill

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- xbill

---

Error logs: `x86_64-linux`

xbill
<pre>configure: creating ./config.status
config.status: creating Makefile
config.status: WARNING:  'Makefile.in' seems to ignore the --datarootdir setting
config.status: creating config.h
Running phase: buildPhase
build flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash -B
gcc -g -O2  -I. -c Bill.c -o Bill.o
gcc -g -O2  -I. -c Bucket.c -o Bucket.o
gcc -g -O2  -I. -c Cable.c -o Cable.o
gcc -g -O2  -I. -c Computer.c -o Computer.o
gcc -g -O2  -I. -c Game.c -o Game.o
Game.c: In function 'parse_args':
Game.c:258:21: error: implicit declaration of function 'strncasecmp' []
  258 |                 if (strncasecmp(argv[i], "-l", 2) == 0) {
      |                     ^~~~~~~~~~~
Game.c:258:48: warning: 'strncasecmp' argument 3 type is 'int' where 'long unsigned int' is expected in a call to built-in function declared without prototype []
  258 |                 if (strncasecmp(argv[i], "-l", 2) == 0) {
      |                                                ^
<built-in>: note: built-in 'strncasecmp' declared here
make: *** [Makefile:66: Game.o] Error 1</pre>

---

Error logs: `aarch64-linux`

xbill
<pre>configure: creating ./config.status
config.status: creating Makefile
config.status: WARNING:  'Makefile.in' seems to ignore the --datarootdir setting
config.status: creating config.h
Running phase: buildPhase
build flags: SHELL=/nix/store/s1qkj0ph0ma64a6743mvkwnabrbw1hsc-bash-5.2p37/bin/bash -B
gcc -g -O2  -I. -c Bill.c -o Bill.o
gcc -g -O2  -I. -c Bucket.c -o Bucket.o
gcc -g -O2  -I. -c Cable.c -o Cable.o
gcc -g -O2  -I. -c Computer.c -o Computer.o
gcc -g -O2  -I. -c Game.c -o Game.o
Game.c: In function 'parse_args':
Game.c:258:21: error: implicit declaration of function 'strncasecmp' []
  258 |                 if (strncasecmp(argv[i], "-l", 2) == 0) {
      |                     ^~~~~~~~~~~
Game.c:258:48: warning: 'strncasecmp' argument 3 type is 'int' where 'long unsigned int' is expected in a call to built-in function declared without prototype []
  258 |                 if (strncasecmp(argv[i], "-l", 2) == 0) {
      |                                                ^
<built-in>: note: built-in 'strncasecmp' declared here
make: *** [Makefile:66: Game.o] Error 1</pre>
