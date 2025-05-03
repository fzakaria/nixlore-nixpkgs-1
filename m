From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: merkuro: Contact system tray item is broken
Date: Sat, 03 May 2025 16:14:26 +0000
Message-ID: <403952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403952
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After a recent update a Contact item shows up in my system tray on Plasma, but clicking on it just yields a pane with an error message:

```
file:///nix/store/5ql009ywvm58wswkv7k2wk2vxvkq6kpc-merkuro-25.04.0/share/plasma/plasmoids/org.kde.merkuro.contact.applet/contents/ui/main.qml:48:26: Type ContactsPage unavailable

file:///nix/store/5ql009ywvm58wswkv7k2wk2vxvkq6kpc-merkuro-25.04.0/share/plasma/plasmoids/org.kde.merkuro.contact.applet/contents/ui/ContactsPage.qml:92:19: Type ContactListItem unavailable

qrc:/qt/qml/org/kde/merkuro/contact/ContactListItem.qml:22:1: module "org.kde.contacts" is not installed
```

### Steps to reproduce

Enable plasma6 and kde-pim with merkuro.

### Expected behaviour

System tray item works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 25.05 (Warbler), 25.05.20250502.c28373c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/0r14j27g5djbl1s0fhs6lbp6p381xwj2-source`

### Notify maintainers

@K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403952
