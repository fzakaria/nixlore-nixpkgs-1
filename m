From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add openssh to PATH, refactor
Date: Thu, 03 Jul 2025 20:42:46 +0000
Message-ID: <422189.c3033579304@nixpkgs.nixlore.dev>
In-Reply-To: <422189@nixpkgs.nixlore.dev>
References: <422189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422189#issuecomment-3033579304
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422189`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16060070357

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- restic
- resticprofile
- restique

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- backrest
- deja-dup
- prometheus-restic-exporter
- restic
- resticprofile
- restique

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- prometheus-restic-exporter
- resticprofile
- restique

  :white_check_mark: 1 package built:

- restic

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- backrest
- resticprofile
- restique

  :white_check_mark: 2 packages built:

- prometheus-restic-exporter
- restic

---

Error logs: `aarch64-darwin`

backrest
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zvpw5xzxxm9xsa6jvna06idivchgnpcy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }</pre>

resticprofile
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9is35ikazdrp0b2mmh69xipk4sppcd8s-source</pre>
