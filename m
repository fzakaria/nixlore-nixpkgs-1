From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 03 Mar 2025 00:12:47 +0000
Message-ID: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft PR starts update work for the upcoming GNOME 48 release.

- Schedule: https://release.gnome.org/calendar/ Release: 2025-03-19
- Project: https://github.com/orgs/NixOS/projects/91
- Previous major releases: https://github.com/NixOS/nixpkgs/pull/333911, https://github.com/NixOS/nixpkgs/pull/291339
- Tool for reviewing changes: https://github.com/jtojnar/nonemast
- Release announcement: https://release.gnome.org/48/
- Hydra jobset: TBD

### Major changes

- GTK 4 apps will crash if init is not early enough: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/7836
- GI bindings might use wrong getter https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/529
- pygobject3 switched to libgirepository-2.0, there are downstream reports of some libpeas plugins breaking https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1099164

### How to help

TBD

### Depends on

- #390268

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386514
base-commit: 2eaed935af2d12860d609af6bfad391b0b150941
