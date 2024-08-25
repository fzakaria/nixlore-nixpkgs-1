From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostwriter doesn't run and returns SIGSEGV
Date: Sun, 25 Aug 2024 02:31:46 +0000
Message-ID: <337146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337146
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

kdePackages.ghostwriter package is not working, because of missing dependencies, returns `SIGSEGV` when trying to run it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kdePackages.ghostwriter
2. Run ghostwriter

### Expected behavior

Ghostwriter application should run

### Screenshots

![image](https://github.com/user-attachments/assets/3187216e-300a-48c3-9c16-b1ac6a370be4)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/qt-kde
@K900
@NickCao
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337146
