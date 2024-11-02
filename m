From: "alexnils" <alexnils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't launch Telegram on Cinnamon: Gtk-WARNING **: 22:14:48.808: Unable to locate theme engine in module_path: "murrine"
Date: Sat, 02 Nov 2024 12:46:26 +0000
Message-ID: <353111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353111
X-GitHub-Login: alexnils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I recently started getting problems using the unstable version of Telegram using Cinnamon (stable, i.e. 6.0.4). I'm also using the same Telegram version (5.6.3) on GNOME stable and it works without problems, so I guess this has something to do with Cinnamon.

I first got this error when launching Telegram:

`(.telegram-desktop-wrapped:2143): Gtk-WARNING **: 22:14:48.808: Unable to locate theme engine in module_path: "murrine",`

Just to test, I added `gtk-engine-murrine` to my configuration and now I get this error:

`zsh: segmentation fault (core dumped)  telegram-desktop`

When any of these two errors occur, the application will not run.

### Notify maintainers
@NickCao

### Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.6122.080166c15633`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353111
