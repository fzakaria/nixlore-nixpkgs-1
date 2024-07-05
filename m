From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with projectM and Wayland in Qt6
Date: Fri, 05 Jul 2024 22:26:25 +0000
Message-ID: <324915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324915
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

projectM crashes when opening the "menu" screen for the second time.

This issue began after installing KDE Plasma 6.0.5.

Current version of projectM is at 3.12, and there are newer versions of projectM available (4.0+). Recommendation: update projectM package.
```
projectM-pulseaudio
Default config: /nix/store/pjfiwkpvgyl6gacg5x7kgzbi13cmrl7i-projectm-3.1.12/share/projectM/config.inp
reading /home/nprevail/.projectM/config.inp 
[projectM] config file: /home/nprevail/.projectM/config.inp
unconnected: connecting...
connectHelper:  "alsa_output.pci-0000_09_00.6.analog-stereo.monitor"
CREATED
READY
wl_subsurface@101: error 0: no parent
The Wayland connection experienced a fatal error: Protocol error
```
### Steps To Reproduce

1. Steps to reproduce the behavior:
2. Open projectM
3. Open menu or "right click" anywhere on the program screen
4. *opens menu screen; normal operation*
5. "right click" anywhere on program screen to close menu
6. "right click" again, anywhere on program screen, and projectM will crash.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/324915
