From: "starsep" <starsep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rare (epic/legendary GUI) 1.10.11 crash after starting freshly installed
Date: Thu, 12 Sep 2024 16:58:53 +0000
Message-ID: <341417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341417
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
rare (epic/legendary GUI) 1.10.11 is crashing after starting. Freshly installed on NixOS.
I don't know whether that's issue with Rare or packaging.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install rare
2. Run rare

### Expected behavior
rare shouldn't crash

### Additional context
Output of `rare`:
```
(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: cannot register existing type 'GdkDisplayManager'

(python3.11:2111731): GLib-CRITICAL **: 18:50:02.769: g_once_init_leave_pointer: assertion 'result != 0' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: invalid (NULL) pointer instance

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: invalid (NULL) pointer instance

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: cannot register existing type 'GdkDisplay'

(python3.11:2111731): GLib-CRITICAL **: 18:50:02.769: g_once_init_leave_pointer: assertion 'result != 0' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: g_type_register_static: assertion 'parent_type > 0' failed

(python3.11:2111731): GLib-CRITICAL **: 18:50:02.769: g_once_init_leave_pointer: assertion 'result != 0' failed

(python3.11:2111731): GLib-GObject-CRITICAL **: 18:50:02.769: g_object_new_with_properties: assertion 'G_TYPE_IS_OBJECT (object_type)' failed
[1]    2111731 segmentation fault (core dumped)  rare
```

### Notify maintainers
At the moment no maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.39, NixOS, 24.05 (Uakari), 24.05.4798.f4c846aee8e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341417
