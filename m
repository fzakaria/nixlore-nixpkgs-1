From: "Konecho" <Konecho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mihomo.configFile can not be null
Date: Sun, 26 May 2024 03:28:27 +0000
Message-ID: <314744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314744
X-GitHub-Login: Konecho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
https://github.com/NixOS/nixpkgs/blob/30006917d1ff1ecc78a32e62e291b41f13597c31/nixos/modules/services/networking/mihomo.nix#L19-L20
https://github.com/NixOS/nixpkgs/blob/30006917d1ff1ecc78a32e62e291b41f13597c31/nixos/modules/services/networking/mihomo.nix#L76
raise `error: cannot coerce null to a string`
### Steps To Reproduce
Steps to reproduce the behavior:
1. just add `services.mihomo.enable = true;`
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Guanran928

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
GitHub: https://github.com/NixOS/nixpkgs/issues/314744
