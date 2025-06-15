From: "fisuri" <fisuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpi-imager: module "adwaita-dark" is not installed
Date: Sun, 15 Jun 2025 09:28:45 +0000
Message-ID: <416914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416914
X-GitHub-Login: fisuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm using gnome-48, and when I start the application, I get the following message

```
QQmlApplicationEngine failed to load component
qrc:/main.qml: module "adwaita-dark" is not installed
```

### Steps to reproduce

```nix run nixpkgs#rpi-imager```

### Expected behaviour

Launching the app

### Screenshots

![Image](https://github.com/user-attachments/assets/efdf5bf3-e508-4862-ad58-8179978dde92)

### Relevant log output

```console
run nixpkgs#rpi-imager -- --debug


QQmlApplicationEngine failed to load component
qrc:/main.qml: module "adwaita-dark" is not installed
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source
```

### Notify maintainers

@ymarkus @anthonyroussel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416914
