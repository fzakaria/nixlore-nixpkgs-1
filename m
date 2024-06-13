From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Thu, 13 Jun 2024 09:47:57 +0000
Message-ID: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After #319524  bricking my machine I'm trying to `nixos-install` now. However `nixos-install` also doesn't work.

### Steps To Reproduce

set `system.etc.overlay.enable = true` in `configuration.nix` and run `nixos-install`

https://github.com/NixOS/nixpkgs/assets/628387/33c7a3f6-4210-42b5-bc00-d02c66a00757

### Expected behavior

NixOS-install succeeds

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
GitHub: https://github.com/NixOS/nixpkgs/issues/319533
