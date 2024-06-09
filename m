From: "vegamink" <vegamink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mprime: "PrimeNet" authentication failure
Date: Sun, 09 Jun 2024 01:29:25 +0000
Message-ID: <318398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318398
X-GitHub-Login: vegamink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Package "mprime" is supposed to have a set of special "secret" keys that allow it to authenticate with the PrimeNet server, but these keys are only included with the pre-compiled binaries supplied by the author.

Since NixOS compiles mprime from source this authentication functionality is absent, rendering the package nearly useless, unless your only goal is to use mprime for "stress testing".

### Steps To Reproduce

1. Install the [mprime](https://github.com/NixOS/nixpkgs/tree/nixos-24.05/pkgs/tools/misc/mprime) package.
2. Attempt to authenticate with the PrimeNet server to get work.

### Expected behavior
The package should be able to authenticate with the PrimeNet server.

### Screenshots
[error.txt](https://github.com/user-attachments/files/15750117/error.txt)

### Additional context
Using the pre-compiled binaries would solve this issue. They are available here: https://www.mersenne.org/download/
I am friends with the author of mprime so if additional information is needed I have a way to get it easily.

### Notify maintainers
I don't see a maintainer for this package.
(I would be willing to maintain this package. I am not experienced but I like to learn.)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.984.0b8e7a1ae5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318398
