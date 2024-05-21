From: "lVentus" <lVentus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RNote crash
Date: Tue, 21 May 2024 11:37:52 +0000
Message-ID: <313375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313375
X-GitHub-Login: lVentus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Crash after some draw. Especialy when using selector or creating a new tab
And sometimes , pen draw become rectangle selector.
I don't know it is rnote's problem or pkgs problem or My nixos config problem. I report an issue both sides.

### Steps To Reproduce
Steps to reproduce the behavior:
just draw or open a new Tab

### Expected behavior
work normally

### Additional context
here is the log:
```
(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:108:46-47: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:109:56-57: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:111:56-57: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:112:58-59: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:113:57-58: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.553: Theme parser error: gtk.css:114:59-60: Expected a valid selector

(rnote:3687): Gtk-WARNING **: 11:42:05.842: Allocating size to RnAppWindow 0x55ab188290a0 without calling gtk_widget_measure(). How does the code know the size to allocate?

(rnote:3687): Gtk-WARNING **: 11:42:06.018: Allocating size to RnAppWindow 0x55ab188290a0 without calling gtk_widget_measure(). How does the code know the size to allocate?
Segmentation fault (core dumped)
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240515.33d1e75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/store/0qd773b63yg8435w8hpm13zqz7iipcbs-source````

using flakes and HM
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313375
