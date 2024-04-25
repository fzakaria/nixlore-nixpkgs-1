From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME does not have a cursor style by default
Date: Thu, 25 Apr 2024 01:47:48 +0000
Message-ID: <306678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306678
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When installing recent versions of NixOS (unstable within the last couple of months or so), GNOME seems to be installed without the default Adwaita cursor theme.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install NixOS with GNOME

### Expected behavior

Cursors should have a reasonable size and shape in most applications by default.

### Additional context

Workaround: In GNOME Tweaks → Appearance, set the cursor style from "" (nothing) to "Adwaita _(default)_". Alternatively, set

```
programs.dconf.profiles.user.databases = [
  {
    settings."org/gnome/desktop/interface".cursor-theme = "Adwaita";
  }
];
```

### Notify maintainers



### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre615148.6143fc5eeb9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306678
