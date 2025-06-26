From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-lsp: init at 0.1.0
Date: Thu, 26 Jun 2025 15:03:54 +0000
Message-ID: <420044.c3008815628@nixpkgs.nixlore.dev>
In-Reply-To: <420044@nixpkgs.nixlore.dev>
References: <420044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420044#issuecomment-3008815628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420044`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15905194222

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- systemd-lsp

---

Error logs: `x86_64-linux`

systemd-lsp
<pre>Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25
shrinking /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp
checking for references to /build/ in /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25...
patching script interpreter paths in /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25
stripping (with command strip and flags -S -p) in  /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0-unstable-2025-06-25 in the output of the command /nix/store/pvhvjj41rsa10aqhn6d7824carfzhrxw-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp --version
[2025-06-26T14:54:30.851Z INFO  systemd_lsp] systemdls starting as LSP server
[2025-06-26T14:54:30.851Z INFO  systemd_lsp] Log level: INFO
[2025-06-26T14:54:30.851Z INFO  systemd_lsp] Initializing systemd language server components
[2025-06-26T14:54:30.851Z INFO  systemd_lsp] Creating new SystemdLanguageServer instance
[2025-06-26T14:54:30.852Z INFO  systemd_lsp] Starting LSP server</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- systemd-lsp

---

Error logs: `aarch64-linux`

systemd-lsp
<pre>Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25
shrinking /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp
checking for references to /build/ in /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25...
patching script interpreter paths in /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25
stripping (with command strip and flags -S -p) in  /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0-unstable-2025-06-25 in the output of the command /nix/store/jxdkigd7jrfx1ydhn6w4rhf858vg87vl-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp --version
[2025-06-26T14:54:24.191Z INFO  systemd_lsp] systemdls starting as LSP server
[2025-06-26T14:54:24.191Z INFO  systemd_lsp] Log level: INFO
[2025-06-26T14:54:24.191Z INFO  systemd_lsp] Initializing systemd language server components
[2025-06-26T14:54:24.191Z INFO  systemd_lsp] Creating new SystemdLanguageServer instance
[2025-06-26T14:54:24.192Z INFO  systemd_lsp] Starting LSP server</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- systemd-lsp

---

Error logs: `x86_64-darwin`

systemd-lsp
<pre>Finished cargoCheckHook
checkPhase completed in 36 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-systemd-lsp-0-unstable-2025-06-25.drv-0/ in /nix/store/j6kjlsaxzjj8wrr5bpb4l1pfhg9jyvcj-systemd-lsp-0-unstable-2025-06-25...
patching script interpreter paths in /nix/store/j6kjlsaxzjj8wrr5bpb4l1pfhg9jyvcj-systemd-lsp-0-unstable-2025-06-25
stripping (with command strip and flags -S) in  /nix/store/j6kjlsaxzjj8wrr5bpb4l1pfhg9jyvcj-systemd-lsp-0-unstable-2025-06-25/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0-unstable-2025-06-25 in the output of the command /nix/store/j6kjlsaxzjj8wrr5bpb4l1pfhg9jyvcj-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp --version
[2025-06-26T15:03:19.499Z INFO  systemd_lsp] systemdls starting as LSP server
[2025-06-26T15:03:19.499Z INFO  systemd_lsp] Log level: INFO
[2025-06-26T15:03:19.499Z INFO  systemd_lsp] Initializing systemd language server components
[2025-06-26T15:03:19.499Z INFO  systemd_lsp] Creating new SystemdLanguageServer instance
[2025-06-26T15:03:19.503Z INFO  systemd_lsp] Starting LSP server</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- systemd-lsp

---

Error logs: `aarch64-darwin`

systemd-lsp
<pre>
Finished cargoCheckHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-systemd-lsp-0-unstable-2025-06-25.drv-0/ in /nix/store/62i58g063psnr8pqzii0ixn4w877cfra-systemd-lsp-0-unstable-2025-06-25...
patching script interpreter paths in /nix/store/62i58g063psnr8pqzii0ixn4w877cfra-systemd-lsp-0-unstable-2025-06-25
stripping (with command strip and flags -S) in  /nix/store/62i58g063psnr8pqzii0ixn4w877cfra-systemd-lsp-0-unstable-2025-06-25/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 0-unstable-2025-06-25 in the output of the command /nix/store/62i58g063psnr8pqzii0ixn4w877cfra-systemd-lsp-0-unstable-2025-06-25/bin/systemd-lsp --version
[2025-06-26T14:56:07.051Z INFO  systemd_lsp] systemdls starting as LSP server
[2025-06-26T14:56:07.051Z INFO  systemd_lsp] Log level: INFO
[2025-06-26T14:56:07.051Z INFO  systemd_lsp] Initializing systemd language server components
[2025-06-26T14:56:07.051Z INFO  systemd_lsp] Creating new SystemdLanguageServer instance
[2025-06-26T14:56:07.055Z INFO  systemd_lsp] Starting LSP server</pre>
