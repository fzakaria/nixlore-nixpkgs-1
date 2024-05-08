From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy fails to build on platform riscv64
Date: Wed, 08 May 2024 10:15:43 +0000
Message-ID: <310067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310067
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Caddy fails to build for riscv64
```
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/caddy
       > buildPhase completed in 41 seconds
       > Running phase: installPhase
       > /nix/store/75lnjrxbkj4s6mrd77lqnck64aik88sx-stdenv-linux/setup: line 119: /nix/store/gbvs2sikhr4rn6s5baxwy43y27vbq30s-caddy-riscv64-unknown-linux-gnu-2.7.6/bin/caddy: cannot execute binary file: Exec format error
       > /nix/store/75lnjrxbkj4s6mrd77lqnck64aik88sx-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310067
