From: "Zonsopkomst" <Zonsopkomst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-desktop/gdm?: Screen Lock requires GDM
Date: Tue, 10 Jun 2025 20:05:48 +0000
Message-ID: <415677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415677
X-GitHub-Login: Zonsopkomst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After rebuilding my laptop [weda](https://git.disroot.org/Zonsopkomst/flake/src/branch/clan), I no longer can use the screen lock function from Gnome.  The screen lock icon has disappeared.  I tried using Gnome xorg and wayland and the same issue occurs on both.  There was a notification that popped up under one that said something to the effect that "Screen lock has been disabled as it requires GDM."  I was unable to screenshot it and it disappeared without staying in the notification area.  I did not see any logs related to it.

My log-in screen works fine, but the area around the user/password portion is now white.

I attempted `gsettings reset org.gnome.desktop.lockdown disable-lock-screen` in the terminal, but to no avail.

I also set, under "Privacy & Security" > "Blank Screen Delay" to 1 minute to test if the screen lock still works automatically.  It does not. 

Please let me know if I can provide any logs or other relevant information.

### Steps to reproduce

Start system, log in, missing screen lock icon and function.

### Expected behaviour

Screen lock icon is available in upper right corner and locks the screen when used.

### Screenshots

_No response_

### Relevant log output

```console
Please let me know if there is anything useful I can provide.
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.19800101.08fcb0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/zjg47lnn9zksy2lkd1507cr6ispxizas-source`
```

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415677
