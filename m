From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install asks for experimental flake option even if no flake is used and provides wrong command in the error message
Date: Tue, 25 Jun 2024 18:42:14 +0000
Message-ID: <322473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322473
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing a 24.05
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a nixos installation iso (in my case it was the nixos-24.05.20240623.e4509b3)
2. make disk ready, generate minimalistic config + hardware config with no use of flakes
3. nixos-install

### Expected behavior
A clear and concise description of what you expected to happen.
it installs

### Screenshots
If applicable, add screenshots to help explain your problem.
https://github.com/NixOS/nixpkgs/assets/11199213/0d718a84-9849-4b30-a21e-ef1f4b7423c7
https://github.com/NixOS/nixpkgs/assets/11199213/a1395efc-e0a6-42c0-b8c6-ef7139e7f908
https://github.com/NixOS/nixpkgs/assets/11199213/b55d56be-065d-4603-9d66-ee1da0b4e2d1

### Steps to workaround
call nixos-install with --option extra-experimental-features flakes (which is not the '--extra-experimental-features flakes' which is provided in the error message)

### Additional context
Add any other context about the problem here.
no flake is used in my minimal initial configuration.nix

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
GitHub: https://github.com/NixOS/nixpkgs/issues/322473
