From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-power-menu: 0.2.6 -> 0.2.7
Date: Wed, 18 Jun 2025 15:26:16 +0000
Message-ID: <417887.c2984684919@nixpkgs.nixlore.dev>
In-Reply-To: <417887@nixpkgs.nixlore.dev>
References: <417887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417887#issuecomment-2984684919
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417887`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15736893288

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- wofi-power-menu

---

Error logs: `x86_64-linux`

wofi-power-menu
<pre>test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 31 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7
shrinking /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7/bin/.wofi-power-menu-wrapped
checking for references to /build/ in /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7...
patching script interpreter paths in /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7
stripping (with command strip and flags -S -p) in  /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.2.7 in the output of the command /nix/store/lbg006kg8hnnzjnrjp6fjq2ywhf1dk95-wofi-power-menu-0.2.7/bin/wofi-power-menu --version
wofi-power-menu 0.2.6</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- wofi-power-menu

---

Error logs: `aarch64-linux`

wofi-power-menu
<pre>
test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7
shrinking /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7/bin/.wofi-power-menu-wrapped
checking for references to /build/ in /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7...
patching script interpreter paths in /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7
stripping (with command strip and flags -S -p) in  /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.2.7 in the output of the command /nix/store/1nylviz60k0qjwwr9w5m7c0bwfcn5lz6-wofi-power-menu-0.2.7/bin/wofi-power-menu --version
wofi-power-menu 0.2.6</pre>
