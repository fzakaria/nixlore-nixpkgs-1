From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: dark mode does not work
Date: Fri, 10 May 2024 12:56:34 +0000
Message-ID: <310578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310578
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

There is no way to enable dark mode in libreoffice. The system mode (GNOME) is set to dark and the settings are set and yet it's still light themed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open any version of LO
2. Set Options -> View -> Appearance -> Mode to "Dark"
3. Observe no change in theme, even upon restart.

### Expected behavior
A clear and concise description of what you expected to happen.

It should "just work".

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/issues/294500

### Notify maintainers

@7c6f434c

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

e9be42459999a253a9f92559b1f5b72e1b44c13d
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310578
