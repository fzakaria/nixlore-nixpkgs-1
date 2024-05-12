From: "svdarren" <svdarren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python_module/fastapi does not expose the CLI program
Date: Sun, 12 May 2024 19:59:55 +0000
Message-ID: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161
X-GitHub-Login: svdarren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
FastAPI is implemented as a python module.  However, the upstream project includes a CLI program that is not currently supported by the nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p python311Packages.fastapi`
2. `fastapi`
3. `fastapi: command not found`

Alternately, this is documented here --> https://search.nixos.org/packages?channel=23.11&show=python311Packages.fastapi&from=0&size=50&sort=relevance&type=packages&query=fastapi

### Expected behavior
Add the CLI program to the current package definition

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@charlesbaynham
@wd15

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.20240501.0638fe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311161
