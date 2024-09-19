From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synology Drive Client on Apple Silicon doesn't start
Date: Thu, 19 Sep 2024 09:58:22 +0000
Message-ID: <342994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342994
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [Synology Drive Client](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/synology-drive-client/default.nix#L8) is installed, but it doesn't start.

I had it previously installed via nix-homebred. Removed that and added it via the nix package linked above.

Is there any configuration that needs to be reset? Where can I see an error message?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `Synology Drive Client` via nix-homebrew
2. remove it and install it via Nixpkgs (and home-manager)
3. rebooting doesn't start the app
4. manually opening the app doesn't start it (without an error message)

### Expected behavior
The app starts, an icon is seen in the menu bar and the existing configuration is picked-up.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@MoritzBoehme
@jcouyang

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` 
- system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/6p3p9axsr8grjq74wm9rp6y5vh0kscqy-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342994
