From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.69.3 -> 1.70.0
Date: Wed, 18 Jun 2025 01:39:45 +0000
Message-ID: <417691.r2937477918@nixpkgs.nixlore.dev>
In-Reply-To: <417691@nixpkgs.nixlore.dev>
References: <417691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417691#pullrequestreview-2937477918
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result for [#417691](https://github.com/NixOS/nixpkgs/pull/417691)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417691`

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/15721508439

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
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zvpw5xzxxm9xsa6jvna06idivchgnpcy-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }</pre>

celeste
<pre>   Compiling powerfmt v0.2.0
   Compiling regex-syntax v0.8.4
   Compiling parking_lot_core v0.9.10
   Compiling untrusted v0.9.0
   Compiling proc-macro-crate v1.3.1
   Compiling regex-automata v0.4.7
   Compiling deranged v0.3.11
   Compiling async-lock v3.4.0
   Compiling polling v3.7.2
   Compiling heck v0.3.3
   Compiling aho-corasick v1.1.3
   Compiling percent-encoding v2.3.1
   Compiling vcpkg v0.2.15
   Compiling yansi v1.0.1
   Compiling core-foundation-sys v0.8.6
   Compiling event-listener v2.5.3
   Compiling iana-time-zone v0.1.60
   Compiling time v0.3.36
   Compiling libsqlite3-sys v0.24.2
   Compiling async-io v2.3.3</pre>

resticprofile
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9is35ikazdrp0b2mmh69xipk4sppcd8s-source</pre>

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
buildPhase completed in 1 minutes 55 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-backrest-1.8.1.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/garethgeorge/backrest/internal/api	0.037s
FAIL</pre>

celeste
<pre>   Compiling crc v3.2.1
   Compiling rustls-pemfile v1.0.4
   Compiling sha2 v0.10.8
   Compiling url v2.5.2
   Compiling flume v0.10.14
   Compiling futures-intrusive v0.4.2
   Compiling markup5ever v0.10.1
   Compiling sqlx-rt v0.6.3
   Compiling parking_lot v0.12.3
   Compiling phf_generator v0.11.2
   Compiling webpki-roots v0.22.6
   Compiling sea-query-derive v0.2.0
   Compiling atoi v1.0.0
   Compiling futures v0.3.30
   Compiling gtk4-sys v0.5.5
   Compiling crossbeam-queue v0.3.11
   Compiling phf_shared v0.9.0
   Compiling cssparser v0.27.2
   Compiling ref-cast-impl v1.0.23
   Compiling hashlink v0.8.4</pre>

resticprofile
<pre>Building subPackage ./schedule
Building subPackage ./schedule/mocks
Building subPackage ./schtasks
package github.com/creativeprojects/resticprofile/schtasks: build constraints exclude all Go files in /private/tmp/nix-build-resticprofile-0.31.0.drv-0/source/schtasks
Building subPackage ./shell
Building subPackage ./shell/echo
Building subPackage ./shell/mock
Building subPackage ./systemd
package github.com/creativeprojects/resticprofile/systemd: build constraints exclude all Go files in /private/tmp/nix-build-resticprofile-0.31.0.drv-0/source/systemd
Building subPackage ./term
Building subPackage ./user
Building subPackage ./util
Building subPackage ./util/collect
Building subPackage ./util/maybe
Building subPackage ./util/shutdown
Building subPackage ./util/templates
Building subPackage ./win
buildPhase completed in 1 minutes 24 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }</pre>

Reviewed-by: ryand56 <ryand56@users.noreply.github.com>
