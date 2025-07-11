From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.70.2 -> 1.70.3
Date: Fri, 11 Jul 2025 07:54:24 +0000
Message-ID: <424229.c3061100260@nixpkgs.nixlore.dev>
In-Reply-To: <424229@nixpkgs.nixlore.dev>
References: <424229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424229#issuecomment-3061100260
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424229`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16214369182

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic
- resticprofile
- restique

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- backrest
- celeste
- deja-dup
- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic
- resticprofile
- restique

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- celeste
- resticprofile
- restique

  :white_check_mark: 10 packages built:

- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic

---

Error logs: `x86_64-darwin`

backrest
<pre>Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 4 minutes 26 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.8.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/garethgeorge/backrest/internal/api	1.051s
FAIL</pre>

resticprofile
<pre>Building subPackage ./schedule
Building subPackage ./schedule/mocks
Building subPackage ./schtasks
package github.com/creativeprojects/resticprofile/schtasks: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-0/source/schtasks
Building subPackage ./shell
Building subPackage ./shell/echo
Building subPackage ./shell/mock
Building subPackage ./systemd
package github.com/creativeprojects/resticprofile/systemd: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-0/source/systemd
Building subPackage ./term
Building subPackage ./user
Building subPackage ./util
Building subPackage ./util/collect
Building subPackage ./util/maybe
Building subPackage ./util/shutdown
Building subPackage ./util/templates
Building subPackage ./win
buildPhase completed in 4 minutes 15 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- backrest
- celeste
- resticprofile
- restique

  :white_check_mark: 10 packages built:

- git-annex-remote-rclone
- librclone
- prometheus-restic-exporter
- python312Packages.rclone-python
- python312Packages.rclone-python.dist
- python313Packages.rclone-python
- python313Packages.rclone-python.dist
- rclone
- rclone.man
- restic

---

Error logs: `aarch64-darwin`

backrest
<pre>Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 2 minutes 1 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.8.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/garethgeorge/backrest/internal/api	0.028s
FAIL</pre>

celeste
<pre>   Compiling webpki-roots v0.22.6
   Compiling sea-query-derive v0.2.0
   Compiling atoi v1.0.0
   Compiling futures v0.3.30
   Compiling gtk4-sys v0.5.5
   Compiling crossbeam-queue v0.3.11
   Compiling phf_shared v0.9.0
   Compiling cssparser v0.27.2
   Compiling ref-cast-impl v1.0.23
   Compiling hashlink v0.8.4
   Compiling malloc_buf v0.0.6
   Compiling libloading v0.8.3
   Compiling rustversion v1.0.17
   Compiling dtoa v1.0.9
   Compiling dotenvy v0.15.7
   Compiling home v0.5.9
   Compiling utf-8 v0.7.6
   Compiling bindgen v0.68.1
   Compiling hex v0.4.3
   Compiling sqlx-core v0.6.3</pre>

resticprofile
<pre>Building subPackage ./schedule
Building subPackage ./schedule/mocks
Building subPackage ./schtasks
package github.com/creativeprojects/resticprofile/schtasks: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-0/source/schtasks
Building subPackage ./shell
Building subPackage ./shell/echo
Building subPackage ./shell/mock
Building subPackage ./systemd
package github.com/creativeprojects/resticprofile/systemd: build constraints exclude all Go files in /nix/build/nix-build-resticprofile-0.31.0.drv-0/source/systemd
Building subPackage ./term
Building subPackage ./user
Building subPackage ./util
Building subPackage ./util/collect
Building subPackage ./util/maybe
Building subPackage ./util/shutdown
Building subPackage ./util/templates
Building subPackage ./win
buildPhase completed in 1 minutes 25 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }</pre>
