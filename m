From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: teams-for-linux
Date: Thu, 26 Sep 2024 00:43:27 +0000
Message-ID: <344550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344550
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix --experimental-features "nix-command flakes" build github:nixos/nixpkgs#teams-for-linux`

### Build log
```
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
  • electron-builder  version=24.13.3 os=6.8.0-45-generic
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=linux arch=x64 electron=30.5.1 appOutDir=dist/linux-unpacked
  • copying Electron  source=/tmp/nix-build-teams-for-linux-1.10.2.drv-0/source/electron-dist destination=/tmp/nix-build-teams-for-linux-1.10.2.drv-0/source/dist/linux-unpacked
buildPhase completed in 2 minutes 30 seconds
Running phase: installPhase
~/source/build/icons ~/source
~/source
Copying '/nix/store/8879mjrx3v9wvrnkzx0rvrl78pcsb7kn-teams-for-linux.desktop/share/applications/teams-for-linux.desktop' into '/nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10>
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10.2
checking for references to /tmp/nix-build-teams-for-linux-1.10.2.drv-0/ in /nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10.2...
patching script interpreter paths in /nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10.2
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 1.10.2 in the output of the command /nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10.2/bin/teams-for-linux --help
[173053:0925/172457.795216:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. Y>
[173073:0100/000000.257880:ERROR:zygote_linux.cc(672)] write: Broken pipe (32)
Did not find version 1.10.2 in the output of the command /nix/store/0mdd9wyxbb8xkw6agskx5xls75w5w8ja-teams-for-linux-1.10.2/bin/teams-for-linux --version
[173093:0925/172458.605491:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. Y>
[173115:0100/000000.041296:ERROR:zygote_linux.cc(672)] write: Broken pipe (32)
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@muscaln @qjoly @chvp @khaneliman

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ❄️ | nixos | ~ |  :  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.10-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240923.ea9a0ae`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.0pre20240920_68ba6ff`
 - nixpkgs: `/nix/store/41hh0alwd982zdhfiv8rzs7r42x28002-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344550
