From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enlightenment session missing in GDM
Date: Mon, 30 Dec 2024 09:43:04 +0000
Message-ID: <369335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369335
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After installing DE enlightenment I cannot login into it because my login manager (GDM) does not have any session available to do it.

## Steps To Reproduce

Install enlightenment, logout current session and try to login from GDM into enlightenment from the login screen.

## Expected behavior

A session with name enlightenment in the sessions menu that GDM provides to select, currently I only have available Gnome (wayland and X11) and Hyprland.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 24.11 (Vicuna), 24.11.20241228.9f94733`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`

## Notify maintainers

@matejc , @ftrvxmtrx , @romildo 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369335
