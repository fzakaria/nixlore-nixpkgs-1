From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radamsa: 0.6 -> 0.7
Date: Sun, 23 Feb 2025 14:42:02 +0000
Message-ID: <384451.c2676897085@nixpkgs.nixlore.dev>
In-Reply-To: <384451@nixpkgs.nixlore.dev>
References: <384451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384451#issuecomment-2676897085
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/llmzdq9llm44vfi7gbzl9sx46vfwkqz4-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in tests
tests/udp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/benchmark: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/xpi.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/tcp-client.sh_: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/nop.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/uniq.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/fail.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/sr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/template.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/1k.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/tr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/tcp-serve.sh_: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/xpp.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/li.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/seek.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/bd.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/meta.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ts1.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/tr2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/blank.sh_: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ld.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ts2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/lr2.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/pcapng/pcapng_well_formedness_test.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/pcapng/pcapng_identity_test.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/xpd.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ab.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ft.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/sha256-path.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/sha256.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/run: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/num.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/xps.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/ls.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
tests/xpn.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/bp95if14388zp5s4xh1qhw94arc9rp7l-bash-interactive-5.2p37/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/bash PREFIX=/nix/store/wxdfwd33f4rpin9zl8a5q8sqisfnwh7x-radamsa-0.7 BINDIR=
test -x bin/ol || make bin/ol
make[1]: Entering directory '/private/tmp/nix-build-radamsa-0.7.drv-0/source'
test -f ol.c.gz || wget -O ol.c.gz https://haltp.org/files/ol-0.2.2.c.gz || curl -L -o ol.c.gz https://haltp.org/files/ol-0.2.2.c.gz
gzip -d < ol.c.gz > ol.c
mkdir -p bin
cc -Wall -O3 -o bin/ol ol.c
make[1]: Leaving directory '/private/tmp/nix-build-radamsa-0.7.drv-0/source'
bin/ol -O1 -o radamsa.c rad/main.scm
mkdir -p bin
clang -Wall -O3  -o bin/radamsa radamsa.c
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/bash PREFIX=/nix/store/wxdfwd33f4rpin9zl8a5q8sqisfnwh7x-radamsa-0.7 BINDIR= VERBOSE=y test
mkdir -p tmp
sh tests/run bin/radamsa
Testing bin/radamsa:
 o tests/1k.sh: Generating 1k (trivial)
OK
ok
 o tests/ab.sh: grep: warning: stray \ before "
grep: warning: stray \ before "
ok
 o tests/bd.sh: ok
 o tests/fail.sh: ok
 o tests/ft.sh: ok
 o tests/ld.sh: ok
 o tests/li.sh: ok
 o tests/lr2.sh: ok
 o tests/ls.sh: ok
 o tests/meta.sh: ok
 o tests/nop.sh: ok
 o tests/num.sh: ok
 o tests/seek.sh: ok
 o tests/sha256-path.sh: ok
 o tests/sha256.sh: ok
 o tests/sr.sh: ok
 o tests/template.sh: ok
 o tests/tr.sh: ok
 o tests/tr2.sh: ok
 o tests/ts1.sh: ok
 o tests/ts2.sh: ok
 o tests/udp.sh: (error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
(error: bad call: operator () - args w/ cont #[#<function>])
An error occurred while evaluating: (vector->file (cdr (lcar (udp-packets 9002))) "tmp/udp") :  
  Failed to evaluate  (vector->file (cdr (lcar (udp-packets 9002))) tmp/udp)  because  an error occurred 
Failed to created UDP socket
ERROR
ERROR -  test tests/udp.sh fails
make: *** [Makefile:62: .seal-of-quality] Error 1
```
