From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Tue, 03 Jun 2025 05:37:55 +0000
Message-ID: <412370.r2890736137@nixpkgs.nixlore.dev>
In-Reply-To: <412370@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#pullrequestreview-2890736137
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not build on my local, both nix build and nixpkgs-review

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412370`
Commit: `835eb7af67da8387ee072ef743b2594708777c26`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- recuperabit

---

Error logs: `x86_64-linux`

recuperabit
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vkvl72xm9xcnshg5f81kmpbqm1nk7g1h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/recuperabit/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
ln: failed to create symbolic link '/nix/store/0g17j9w38wgickdwfq43as8i6263nl2j-recuperabit-1.1.6-unstable-2025-03-02/bin/recuperabit': No such file or directory</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- recuperabit

---

Error logs: `aarch64-linux`

recuperabit
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vkvl72xm9xcnshg5f81kmpbqm1nk7g1h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/recuperabit/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
ln: failed to create symbolic link '/nix/store/j8l7dnn23vrig6dykz7syya4a1c7mqvl-recuperabit-1.1.6-unstable-2025-03-02/bin/recuperabit': No such file or directory</pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- recuperabit

---

Error logs: `x86_64-darwin`

recuperabit
<pre>Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vkvl72xm9xcnshg5f81kmpbqm1nk7g1h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/recuperabit/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
ln: failed to create symbolic link '/nix/store/r1jxcjaziwanhyryfvgzba3k6plz6lxq-recuperabit-1.1.6-unstable-2025-03-02/bin/recuperabit': No such file or directory</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- recuperabit

---

Error logs: `aarch64-darwin`

recuperabit
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vkvl72xm9xcnshg5f81kmpbqm1nk7g1h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/recuperabit/utils.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
ln: failed to create symbolic link '/nix/store/1c5kpk3s60x132njmwjr95i4986kswy6-recuperabit-1.1.6-unstable-2025-03-02/bin/recuperabit': No such file or directory</pre>
