From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Addons: org.kde.plasma.webbrowser cant find QtWebEngine
Date: Thu, 14 Nov 2024 16:29:56 +0000
Message-ID: <355933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355933
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

It seems that org.kde.plasma.webbrowser cant find its dependency QtWebEngine and fails. Im unsure why that is, since the only thing related that I could find easily has that exact depency included, so there should be no such issue from what I can tell.
Im talking about https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/kdeplasma-addons/default.nix

Here is the error message I get in text form:
```
file:///nix/store/ghvl0aj0x1vxiv68py9s1b8zj6dcm62n-kdeplasma-addons-6.2.3/share/plasma/plasmoids/org.kde.plasma.webbrowser/contents/ui/main.qml:10:1: module "QtWebEngine" is not installed
```

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have Plasma 6 as the active DE
2. Enter "Edit Mode" to add a Widget
3. Add the preinstalled widget "Web Browser"
4. See the Widget fail with the error message

## Expected behavior

Since the dependency is added to the file mentioned before, I'm pretty sure i wouldn't have to install the QtWebEngine myself, it should be as easy as adding the addon to the Desktop and it working without anything else.

## Screenshots

![image](https://github.com/user-attachments/assets/26ef7a0e-d785-41a6-ba30-6d683dfa506d)

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

## Notify maintainers

@K900 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355933
