From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EasyEffects documentation missing
Date: Sat, 11 Nov 2023 05:50:54 +0000
Message-ID: <266782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266782
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
EasyEffects documentation appears to be inaccessible or missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#easyeffects`
2. Type `F1` or click the hamburger menu -> Manual.
3. Observe no documentation found.

### Expected behavior
Documentation loads in documentation browser.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/3893828/c26686f9-522b-43c4-a054-aebdd30189f3)

### Additional context
Add any other context about the problem here.

### Notify maintainers

Oh snap, I think it's orphaned?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
winston@icarus ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20230927.e3f57c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/x87x8b1dfvmzwgapjqphkgw27am77b37-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266782
