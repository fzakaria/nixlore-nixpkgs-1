From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frida-tools: No module named 'frida._frida'
Date: Sun, 03 Nov 2024 07:50:50 +0000
Message-ID: <353295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353295
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The python module `frida._frida` cannot be found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the package `frida-tools`
2. run any frida command using any arguments
3. get the following error:
```bash
Traceback (most recent call last):
  File "/nix/store/8vlgsxj4czh07jw2i3xlhy58xv9sxjrd-frida-tools-12.5.0/bin/.frida-wrapped", line 6, in <module>
    from frida_tools.repl import main
  File "/nix/store/8vlgsxj4czh07jw2i3xlhy58xv9sxjrd-frida-tools-12.5.0/lib/python3.12/site-packages/frida_tools/repl.py", line 31, in <module>
    from frida_tools.application import ConsoleApplication
  File "/nix/store/8vlgsxj4czh07jw2i3xlhy58xv9sxjrd-frida-tools-12.5.0/lib/python3.12/site-packages/frida_tools/application.py", line 22, in <module>
    import frida._frida as _frida
ModuleNotFoundError: No module named 'frida._frida'
```
### Expected behavior
the frida tools should be able to import the python module `frida._frida` without issues.

### Notify maintainers

@s1341

### Metadata
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353295
