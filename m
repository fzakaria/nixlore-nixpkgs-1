From: "Edwolt" <Edwolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice crash when pressing F1
Date: Wed, 04 Sep 2024 12:44:09 +0000
Message-ID: <339532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339532
X-GitHub-Login: Edwolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When pressing F1, the program crashes and opend the document recover dialog

### Steps To Reproduce
1. Open a libreoffice app (libreoffice writer, libreoffice calc, libreoffice impress, ...)
2. Hit F1
3. The app exhibt the document recover dialog

### Expected behavior
Open the help dialog

### Screenshots
![image](https://github.com/user-attachments/assets/66d42d2b-d81d-4160-adc3-f210309345a1)

### Notify maintainers
@raskin

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.20240827.36bae45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339532
