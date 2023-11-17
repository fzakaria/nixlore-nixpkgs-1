From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop 6.38 fails to start (bus error)
Date: Fri, 17 Nov 2023 07:24:13 +0000
Message-ID: <268050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268050
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
signal-desktop, updated in the latest unstable bf744fe, crashes on startup

### Steps To Reproduce

❯ signal-desktop
Bus error (core dumped)

### Expected behavior

large decrease in free memory, lots more electron, and some secure messages

### Additional context

previous revision works fine (and still runs with explicit store path)

### Notify maintainers

@teutat3s @yayayayaka (from commit f5619ed4 that bumped the version)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11.20231114.bf744fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268050
