From: "etrigan63" <etrigan63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polonium not installing in Plasma 6
Date: Tue, 05 Mar 2024 05:07:07 +0000
Message-ID: <293409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293409
X-GitHub-Login: etrigan63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added the libsForQt5.polonium nixpkg to my plasma 6 configuration but it does not appear despite being present in the kwin folder in /run/current-system/sw. Perhaps a package titled kdePackages.polonium needs to be added for Plasma 6.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add libForQt5.polonium to configuration.nix
2. sudo nixos-rebuild switch
3. reboot
4. polonium missing in kwin scripts control panel.

### Expected behavior
After adding polonium to configuration.nix, rebuilding, and rebooting, polonium should appear in the kwin scripts control panel.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/293409
