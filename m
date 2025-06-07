From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Sat, 07 Jun 2025 12:39:34 +0000
Message-ID: <406393.c2952437965@nixpkgs.nixlore.dev>
In-Reply-To: <406393@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#issuecomment-2952437965
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406393`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15507676611

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- voxinput
- voxinput.passthru.tests.version

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- voxinput
- voxinput.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- voxinput
- voxinput.passthru.tests.version

---

Error logs: `x86_64-darwin`

voxinput
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./internal/audio
Building subPackage ./internal/pid
buildPhase completed in 36 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix-build-voxinput-0.3.0.drv-0/ in /nix/store/9kv4dz06y7443d73ia4scgn46gnhbbsx-voxinput-0.3.0...
patching script interpreter paths in /nix/store/9kv4dz06y7443d73ia4scgn46gnhbbsx-voxinput-0.3.0
stripping (with command strip and flags -S) in  /nix/store/9kv4dz06y7443d73ia4scgn46gnhbbsx-voxinput-0.3.0/lib /nix/store/9kv4dz06y7443d73ia4scgn46gnhbbsx-voxinput-0.3.0/bin
/nix/store/77xmrs9spprmfxiq9ghzz8bsig1wyi0v-stdenv-darwin/setup: line 277: patchelf: command not found</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- voxinput
- voxinput.passthru.tests.version

---

Error logs: `aarch64-darwin`

voxinput
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./internal/audio
Building subPackage ./internal/pid
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix-build-voxinput-0.3.0.drv-0/ in /nix/store/8zhr46nhfvc7mnpzz32sqzljgi6vqq23-voxinput-0.3.0...
patching script interpreter paths in /nix/store/8zhr46nhfvc7mnpzz32sqzljgi6vqq23-voxinput-0.3.0
stripping (with command strip and flags -S) in  /nix/store/8zhr46nhfvc7mnpzz32sqzljgi6vqq23-voxinput-0.3.0/lib /nix/store/8zhr46nhfvc7mnpzz32sqzljgi6vqq23-voxinput-0.3.0/bin
/nix/store/d8302dk9mnwh4z2f10ybs6i24smf15jp-stdenv-darwin/setup: line 277: patchelf: command not found</pre>
