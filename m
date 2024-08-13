From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `everest-mons`: Missing dependency
Date: Tue, 13 Aug 2024 17:03:40 +0000
Message-ID: <334434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334434
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installer fails because of missing `libicu` dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install package
2. Add Celeste instance: `mons add main /home/user/.local/share/Steam/steamapps/common/Celeste/`
3. Try to install Everest mod loader: `mons install --latest main`
4. Installer fails due to missing `libicu` dependency

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
![image](https://github.com/user-attachments/assets/39f0da34-35f5-4c6f-8c50-7b9010cc0535)

### Additional context
Installer succeeds if run with `steam-run` like this:
```
steam-run mons install --latest main
```
### Notify maintainers

@UlyssesZh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240809.5e0ca22`
- multi-user?: `yes`
- sandbox: `relaxed`
- version: `nix-env (Nix) 2.24.0pre20240723_fb450de2`
- nixpkgs: `/nix/store/0jr2kk95c34c0b6yxi75q4fqgb43kqkm-source`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334434
