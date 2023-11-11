From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: should restart on-failure by default
Date: Sat, 11 Nov 2023 10:44:18 +0000
Message-ID: <266837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266837
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently frigate is not set up to restart on failure, which can lead to recording being terminated unexpectedly and events missed when they shouldn’t be.

### Steps To Reproduce
Steps to reproduce the behavior:
1. kill python frigate process
2. visit the web interface or `api/config` to see 503.

### Expected behavior

Frigate should live like a cockroach nest.

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

cc @hexa

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231029.4e43dd4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266837
