From: "arosl" <arosl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stellarium 23.3 reports its version as 80.3
Date: Tue, 07 Nov 2023 18:12:32 +0000
Message-ID: <266112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266112
X-GitHub-Login: arosl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Stellarium 23.3 will report its version as 80.3 and its copyright as 2000-1980 and not 2000-2023

### Steps To Reproduce
Steps to reproduce the behavior:
➜  ~ nix run nixpkgs#stellarium -- -v
Stellarium 80.3

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@kilianar 
@wegank
@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

➜  ~
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266112
