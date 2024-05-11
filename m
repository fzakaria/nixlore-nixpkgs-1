From: "teamwolfyta" <teamwolfyta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Gradio / Gradio Client
Date: Sat, 11 May 2024 06:30:47 +0000
Message-ID: <310761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310761
X-GitHub-Login: teamwolfyta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *Gradio / Gradio Client*

### Build log
```
==================================== ERRORS ====================================
_____________________ ERROR collecting test/test_client.py _____________________
ImportError while importing test module '/build/source/client/python/test/test_client.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/k3701zl6gmx3la7y4dnflcvf3xfy88kh-python3-3.11.9/lib/python3.11/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_client.py:19: in <module>
    from gradio.networking import Server
E   ImportError: cannot import name 'Server' from 'gradio.networking' (/nix/store/jn91mahr5i81lgq3kx8mnh9qk0fvjqfs-python3.11-gradio-sans-reverse-dependencies-4.27.0/lib/python3.11/site-packages/gradio/networking.py)
```
### Additional context

https://hydra.nixos.org/build/259083479

### Notify maintainers

@pbsds

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, NixOS, 24.05 (Uakari), 24.05.20240509.f1010e0`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.22.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310761
