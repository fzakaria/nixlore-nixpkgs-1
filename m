From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] `adwaita-icon-theme-legacy` should be used instead of `adwaita-icon-theme`
Date: Wed, 28 Aug 2024 19:33:42 +0000
Message-ID: <338008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338008
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`adwaita-icon-theme` is not an FDO-compatible icon theme, which is the entire reason that `adwaita-icon-theme-legacy` was created. For compatibility reasons, I think it makes sense to replace references to `adwaita-icon-theme` with `adwaita-icon-theme-legacy`.

## Context

https://gitlab.gnome.org/GNOME/adwaita-icon-theme/-/issues/288

Apps which heavily utilise the FDO spec, sometimes have missing icons due to `adwaita-icon-theme` not following the spec.

## Alternative

`adwaita-icon-theme` could be renamed to `adwaita-icon-theme-minimal`, and `adwaita-icon-theme-legacy` (the one that's *actually an icon theme*) could be renamed to `adwaita-icon-theme`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338008
