From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: systemd-analyze plot doesn't include initrd units
Date: Fri, 08 Dec 2023 09:29:44 +0000
Message-ID: <272851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272851
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

it's this bug which I've been informed doesn't happen to everyone https://github.com/systemd/systemd/issues/29389

@ElvishJerricco

### Steps To Reproduce

The following unrelated reproducer may exhibit the bug, however I'm away from my computer and can't check if it actually does; merely that this bug was annoying me while developing something extremely similar:

https://gist.github.com/lf-/3ad92d06adfec348fa7090e4b5188c51

Just git clone it and nix run :)

### Expected behavior

Should see initrd units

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
GitHub: https://github.com/NixOS/nixpkgs/issues/272851
