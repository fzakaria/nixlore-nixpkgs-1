From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guake package not producing executables (`No module named 'distutils'`)
Date: Mon, 29 Jul 2024 18:34:49 +0000
Message-ID: <330913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330913
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build "github:nixos/nixpkgs/nixpkgs-unstable#guake"`
2. Observe lack of `./result/bin` directory with executables

In contrast this command works as expected: `nix build "github:nixos/nixpkgs/nixos-24.05#guake"`

### Expected behavior

Create `bin` directory with executables to invoke Guake.

### Screenshots
Observe that nixpkgs 24.05 has `guake` and `guake-toggle` in the "Programs provided" section.

https://github.com/user-attachments/assets/14a15290-8e73-489d-928f-e65bd54bfc9e

And unstable does not despite both claiming to have version 3.10 of Guake:

https://github.com/user-attachments/assets/fc6429c5-290d-4141-938e-2c033128d85c

And both branches provide the same package definition.

### Notify maintainers

@msteen

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330913
