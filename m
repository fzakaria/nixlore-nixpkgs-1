From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 23:39:56 +0000
Message-ID: <414553.c2951228620@nixpkgs.nixlore.dev>
In-Reply-To: <414553@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#issuecomment-2951228620
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414553`

Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/15501446245

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- netcap

  :white_check_mark: 5 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap-nodpi
- wandio

---

Error logs: `x86_64-darwin`

netcap
<pre>Building subPackage ./cmd
buildPhase completed in 52 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
?   	github.com/dreadl0ck/netcap/cmd	[no test files]
checkPhase completed in 49 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-netcap-0.6.11.drv-0/ in /nix/store/29lpr0l2nx4ymbkdgbd9822y8f6k9hlv-netcap-0.6.11...
patching script interpreter paths in /nix/store/29lpr0l2nx4ymbkdgbd9822y8f6k9hlv-netcap-0.6.11
stripping (with command strip and flags -S) in  /nix/store/29lpr0l2nx4ymbkdgbd9822y8f6k9hlv-netcap-0.6.11/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.6.11 in the output of the command /nix/store/29lpr0l2nx4ymbkdgbd9822y8f6k9hlv-netcap-0.6.11/bin/net --version
dyld[77373]: Library not loaded: libndpi.so.4.0.0
  Referenced from: <74A137DC-3D0C-3635-A73E-E1F499105EB7> {{storeDir}}/bin/net
  Reason: tried: 'libndpi.so.4.0.0' (no such file), '/usr/local/lib/libndpi.so.4.0.0' (no such file), '/usr/lib/libndpi.so.4.0.0' (no such file, not in dyld cache), '//libndpi.so.4.0.0' (no such file), '/usr/local/lib/libndpi.so.4.0.0' (no such file), '/usr/lib/libndpi.so.4.0.0' (no such file, not in dyld cache)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- netcap

  :white_check_mark: 5 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap-nodpi
- wandio

---

Error logs: `aarch64-darwin`

netcap
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
?   	github.com/dreadl0ck/netcap/cmd	[no test files]
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-netcap-0.6.11.drv-0/ in /nix/store/fqrw2nj2w80z9f6gnxypcw9h45a3c2kf-netcap-0.6.11...
patching script interpreter paths in /nix/store/fqrw2nj2w80z9f6gnxypcw9h45a3c2kf-netcap-0.6.11
stripping (with command strip and flags -S) in  /nix/store/fqrw2nj2w80z9f6gnxypcw9h45a3c2kf-netcap-0.6.11/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0.6.11 in the output of the command /nix/store/fqrw2nj2w80z9f6gnxypcw9h45a3c2kf-netcap-0.6.11/bin/net --version
dyld[66483]: Library not loaded: libndpi.so.4.0.0
  Referenced from: <8BC562D2-E5F6-358D-9884-48295DC98FBA> {{storeDir}}/bin/net
  Reason: tried: 'libndpi.so.4.0.0' (no such file), '/usr/local/lib/libndpi.so.4.0.0' (no such file), '/usr/lib/libndpi.so.4.0.0' (no such file, not in dyld cache), '//libndpi.so.4.0.0' (no such file), '/usr/local/lib/libndpi.so.4.0.0' (no such file), '/usr/lib/libndpi.so.4.0.0' (no such file, not in dyld cache)</pre>
