From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `alacritty-theme`: `passthru.updateScript` is incorrect
Date: Thu, 25 Apr 2024 06:28:00 +0000
Message-ID: <306718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306718
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running the command
```
nix-shell maintainers/scripts/update.nix --argstr package alacritty-theme
```
produces an invalid version
```nix
  version = "yaml-unstable-2024-04-24";
```
### Steps To Reproduce

see above

### Expected behavior

Version should be `0-unstable-...` per guidelines, as there's no valid prior release/tag in the https://github.com/alacritty/alacritty-theme repo.

### Screenshots
n/a

### Additional context

Probably need some additional args passed to nix-update, but the script isn't well documented nor do I know how it works offhand.

Either way, this is currently causing the update bot to produce an incorrect version in #297474.

### Notify maintainers

@nbraud

### Metadata

n/a

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306718
