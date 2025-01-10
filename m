From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: envision-unwrapped
Date: Fri, 10 Jan 2025 01:08:48 +0000
Message-ID: <372527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372527
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set `programs.envision.enable` to `true`
2. Apply config, which builds envision

## Build log

Build Log
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/va9c8fxm3vggwsgaa9aznvrqkplhl36y-envision-e69a7a9
source root is envision-e69a7a9
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k575y7vmli70yyjz1m3fpb7hbm4xdlw1-support-headless-cli.patch
patching file Cargo.lock
patching file Cargo.toml
patching file meson.build
patching file src/constants.rs.in
patching file src/main.rs
Hunk #2 succeeded at 84 (offset 1 line).
Hunk #3 succeeded at 122 (offset 1 line).
patching file src/ui/cmdline_opts.rs
Hunk #1 FAILED at 1.
Hunk #2 FAILED at 8.
Hunk #3 succeeded at 46 (offset 13 lines).
Hunk #4 succeeded at 62 (offset 13 lines).
Hunk #5 succeeded at 102 with fuzz 2 (offset 18 lines).
2 out of 5 hunks FAILED -- saving rejects to file src/ui/cmdline_opts.rs.rej
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

## Notify maintainers

@Pandapip1
@Scrumplex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372527
