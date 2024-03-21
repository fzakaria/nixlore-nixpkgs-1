From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma6: KMail doesn't show a preview
Date: Thu, 21 Mar 2024 12:49:49 +0000
Message-ID: <297710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297710
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As follow-up to https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-2012184171...
I had an issue on Plasma6 with Wayland (and maybe also on X11) that KMail doesn't show a preview.

KDE Bug: https://bugs.kde.org/show_bug.cgi?id=466124
Workaround: Turning the preview off in the settings and on again. Then the preview works for this one session.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use plasma6
2. Open KMail with a mail account configured
3. Preview panel is just empty

### Expected behavior

It would be nice to see the preview.

### Screenshots

Will get some later.

### Notify maintainers

@K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240319.b06025f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297710
