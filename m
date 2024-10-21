From: "4jamesccraven" <4jamesccraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM does not set xdg_session_type when logging into GNOME
Date: Mon, 21 Oct 2024 00:54:18 +0000
Message-ID: <350119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350119
X-GitHub-Login: 4jamesccraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GDM doesn't set this env. variable, which causes applications like brave etc. to not open zenity for file picking.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use GDM to launch GNOME
2. go in application that has a filedialog prompt; observe that no prompt appears
3. relauch the same application, but with `XDG_DESKTOP_SESSION="GNOME"`
4. observe that zenity opens

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350119
