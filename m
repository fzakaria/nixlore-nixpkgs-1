From: "scientiac" <scientiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 KDE Connect Incompatible Version
Date: Mon, 04 Mar 2024 07:11:57 +0000
Message-ID: <293184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293184
X-GitHub-Login: scientiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Could not load plugin from /nix/store/6jmvrs99zl30yz4y6vfrbkl3p5wn41vp-kdeconnect-kde-23.08.5/lib/qt-5.15.12/plugins/plasma/kcms/systemsettings_qwidgets/kcm_kdeconnect.so: The plugin '/nix/store/6jmvrs99zl30yz4y6vfrbkl3p5wn41vp-kdeconnect-kde-23.08.5/lib/qt-5.15.12/plugins/plasma/kcms/systemsettings_qwidgets/kcm_kdeconnect.so' uses incompatible Qt library. (5.15.0) [release]

### Steps To Reproduce
Steps to reproduce the behavior:
Install plasma 6 and enable kde connect.

### Expected behavior
The applet doesn't show up and the settings show this error:
![image](https://github.com/NixOS/nixpkgs/assets/58177655/c34c2fba-ac32-4c3e-9484-73bf0e107a49)

### Additional context
Plasma recently updated to version 6 and I am in the unstable branch.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(scientiac): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/lwyjz70qh12nq6cb7fixl85vryzxqm3c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293184
