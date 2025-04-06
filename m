From: "regkhalil" <regkhalil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kcc: kcc fails to launch
Date: Sun, 06 Apr 2025 22:59:22 +0000
Message-ID: <396679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396679
X-GitHub-Login: regkhalil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Launching kcc installed using the nix package manager on debian fails.

### Steps to reproduce

When running kcc, the app crashes on startup. Run the following command:
`nix run nixpkgs#kcc`

### Expected behaviour

The app should launch properly

### Screenshots

![Image](https://github.com/user-attachments/assets/295c001c-cb8d-4628-bda3-c5e35957e66f)

### Relevant log output
```console
user@system:~$ nix run nixpkgs#kcc
[41.7 MiB DL] unpacking 'github:NixOS/nixpkgs/250b695f41e0e2f5afbf15c6b12480de1fe0001b'[41.7 MiB DL] unpac[41.7 MiB DL] unpacking 'github:NixOS/nixpkgs/250b695f41e0e2f5afbf15Traceback (most recent call last):
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/bin/.kcc-wrapped", line 6, in <module>
    from kindlecomicconverter.startup import start
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/startup.py", line 24, in <module>
    from .shared import dependencyCheck
  File "/nix/store/5kzl31yvagrbljvqxbqy1ywbqcs8a9f5-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/shared.py", line 24, in <module>
    from distutils.version import StrictVersion
ModuleNotFoundError: No module named 'distutils'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-32-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.0`
 - nixpkgs: `/nix/store/xzxxg0sgar2af5nh2waj1yjhnp0mjgzj-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396679
