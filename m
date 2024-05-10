From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deja-dup: BackendException: Could not initialize backend: cannot import name Gio, introspection typelib not found
Date: Fri, 10 May 2024 02:53:04 +0000
Message-ID: <310492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310492
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon attempting to start the backup process, the following error is shown, resulting in the backup failing to start:
```
BackendException: Could not initialize backend: cannot import name Gio, introspection typelib not found
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open deja-dup (Backups)
2. Attempt to create a backup

### Expected behavior
Backup run properly without issues

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/92550746/462fe847-b824-4597-9c92-49a7cc8f4919)

### Additional context
Similar to #310408, but with a different Python library (Gio)

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310492
