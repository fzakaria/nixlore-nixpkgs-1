From: "ssoouurrggrraappeess" <ssoouurrggrraappeess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: Cursor appears double while stationary and/or hovering over certain UI elements
Date: Wed, 25 Jun 2025 21:55:39 +0000
Message-ID: <420053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420053
X-GitHub-Login: ssoouurrggrraappeess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After a few weeks away, I’ve re-installed Nix onto my machine and almost exactly recreated the configuration I had before. However, I’m getting this bug that I’ve never had before, where the cursor will appear double if it sits still and/or hovers over certain UI elements.

I’ve tried to narrow down causes of the issue, but to no avail. It’s not due to any of the GNOME extensions I’m using, the cursor I’m using, the gtk theme I’m using, the system fonts I use, nor whether I use Wayland or X11. Restarting GNOME doesn’t work, and it does it on the log in screen, too.

I posted this to r/NixOS, and somebody linked me a KDE discussion with similar behavior which was not resolved (or at least, not for me). As it happens, if I drop the resolution of my primary monitor to the resolution of the secondary monitor, it seems to go away. I would, of course, hope to use my monitors at their full resolution.

### Steps to reproduce

Use GNOME (on Wayland or X11)
Leave mouse stationary and/or hover over some UI elements

### Expected behaviour

Only one cursor rendered at any given time

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250624.4b1164c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gi1bdb5fzaqn0qhhhqwr3v46p6zndvsh-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420053
