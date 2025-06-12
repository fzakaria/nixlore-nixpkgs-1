From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacebar: refactor package definitions
Date: Thu, 12 Jun 2025 15:14:28 +0000
Message-ID: <415363.c2967249105@nixpkgs.nixlore.dev>
In-Reply-To: <415363@nixpkgs.nixlore.dev>
References: <415363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415363#issuecomment-2967249105
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415363`

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/15614348234

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spacebar

---

Error logs: `x86_64-darwin`

spacebar
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vnfgk74ahvpwwmn0cmmrckgw9iym83jc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash
rm -rf ./bin
mkdir -p ./bin
clang src/manifest.m -std=c99 -Wall -DDEBUG -g -O0 -fvisibility=hidden -mmacosx-version-min=10.13 -F/System/Library/PrivateFrameworks -framework Carbon -framework Cocoa -framework CoreServices -framework SkyLight -framework ScriptingBridge -framework IOKit -o bin/spacebar
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/77xmrs9spprmfxiq9ghzz8bsig1wyi0v-stdenv-darwin/setup: line 1772: installManpage: command not found</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spacebar

---

Error logs: `aarch64-darwin`

spacebar
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vnfgk74ahvpwwmn0cmmrckgw9iym83jc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/8ivrpmp3arvxbr6imdwm2d28q9cjsqvi-bash-5.2p37/bin/bash
rm -rf ./bin
mkdir -p ./bin
clang src/manifest.m -std=c99 -Wall -DDEBUG -g -O0 -fvisibility=hidden -mmacosx-version-min=10.13 -F/System/Library/PrivateFrameworks -framework Carbon -framework Cocoa -framework CoreServices -framework SkyLight -framework ScriptingBridge -framework IOKit -o bin/spacebar
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 1772: installManpage: command not found</pre>
