From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Wed, 18 Jun 2025 19:05:32 +0000
Message-ID: <402853.c2985401016@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#issuecomment-2985401016
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 402853`

Logs: https://github.com/madeddie/nixpkgs-review-gha/actions/runs/15741334067

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- openhue-cli

---

Error logs: `x86_64-linux`

openhue-cli
<pre>ok  	openhue-cli/cmd/version	0.003s
ok  	openhue-cli/openhue	0.003s
ok  	openhue-cli/util	0.006s
ok  	openhue-cli/util/color	0.002s
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17
shrinking /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17/bin/openhue
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17
stripping (with command strip and flags -S -p) in  /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.17 in the output of the command /nix/store/ssairjwgb8qlbszsvc803lvccrjjshac-openhue-cli-0.17/bin/openhue version
Error: $HOME is not defined</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- openhue-cli

---

Error logs: `aarch64-linux`

openhue-cli
<pre>ok  	openhue-cli/cmd/version	0.002s
ok  	openhue-cli/openhue	0.002s
ok  	openhue-cli/util	0.006s
ok  	openhue-cli/util/color	0.002s
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17
shrinking /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17/bin/openhue
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17
stripping (with command strip and flags -S -p) in  /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.17 in the output of the command /nix/store/mid7pdfxh0704xqqpsfzhgbfv1hqxn8f-openhue-cli-0.17/bin/openhue version
Error: $HOME is not defined</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openhue-cli

---

Error logs: `x86_64-darwin`

openhue-cli
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	openhue-cli/cmd/get	0.018s
ok  	openhue-cli/cmd/setup	0.015s
ok  	openhue-cli/cmd/version	0.015s
ok  	openhue-cli/openhue	0.016s
ok  	openhue-cli/util	0.018s
ok  	openhue-cli/util/color	0.008s
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-openhue-cli-0.17.drv-0/ in /nix/store/gjv0xx4iixzf26hxd6fdy3apkqizq8rk-openhue-cli-0.17...
patching script interpreter paths in /nix/store/gjv0xx4iixzf26hxd6fdy3apkqizq8rk-openhue-cli-0.17
stripping (with command strip and flags -S) in  /nix/store/gjv0xx4iixzf26hxd6fdy3apkqizq8rk-openhue-cli-0.17/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.17 in the output of the command /nix/store/gjv0xx4iixzf26hxd6fdy3apkqizq8rk-openhue-cli-0.17/bin/openhue version
Error: $HOME is not defined</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- openhue-cli

---

Error logs: `aarch64-darwin`

openhue-cli
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	openhue-cli/cmd/get	0.009s
ok  	openhue-cli/cmd/setup	0.009s
ok  	openhue-cli/cmd/version	0.008s
ok  	openhue-cli/openhue	0.007s
ok  	openhue-cli/util	0.014s
ok  	openhue-cli/util/color	0.004s
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-openhue-cli-0.17.drv-0/ in /nix/store/5bxxvvsmq1jvz5yj9716aw4h4c26814k-openhue-cli-0.17...
patching script interpreter paths in /nix/store/5bxxvvsmq1jvz5yj9716aw4h4c26814k-openhue-cli-0.17
stripping (with command strip and flags -S) in  /nix/store/5bxxvvsmq1jvz5yj9716aw4h4c26814k-openhue-cli-0.17/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.17 in the output of the command /nix/store/5bxxvvsmq1jvz5yj9716aw4h4c26814k-openhue-cli-0.17/bin/openhue version
Error: $HOME is not defined</pre>
