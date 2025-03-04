From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kinfocenter: failed to load vulkan
Date: Tue, 04 Mar 2025 02:17:33 +0000
Message-ID: <386899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386899
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Kinfocenter uses vulkan to determine which gpu in your system is integrated or dedicated, but it fails for some reason, so it doesn't show that info 

![Image](https://github.com/user-attachments/assets/385498ce-d24d-4ae2-b98c-1b20f3d2d0b6)


### Steps to reproduce

Open kinfocenter

### Expected behaviour

Kinfocenter is able to show the type of gpu 

### Screenshots


![Image](https://github.com/user-attachments/assets/d4b2af76-807e-4042-b013-913092a47519)

### Relevant log output

```console
qt.qml.typeregistration: Invalid QML element name "Hint"; value type names should begin with a lowercase letter
Failed to load vulkan: Cannot load library vulkan: vulkan: cannot open shared object file: No such file or directory
initInstance: No Vulkan library available
Failed to create platform Vulkan instance
Failed to create vulkan instance
GPU count mismatch (from vulkan) 0 1
Looking at QList("/nix/store/w0yfyv94whywa07qzccdw08qhxcbgplf-systemsettings-6.3.2/bin", "/nix/store/ma3srbzm2ws7impa7ixw6qh623sd8bax-qtbase-6.8.2/libexec", "/nix/store/ma3srbzm2ws7impa7ixw6qh623sd8bax-qtbase-6.8.2/libexec/kf6", "/nix/store/ig9235lz830wn1qqf3zrb2x2qd3bcd7s-kinfocenter-6.3.2/libexec", "/nix/store/ig9235lz830wn1qqf3zrb2x2qd3bcd7s-kinfocenter-6.3.2/libexec") "/nix/store/ig9235lz830wn1qqf3zrb2x2qd3bcd7s-kinfocenter-6.3.2/libexec/kinfocenter-opengl-helper"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.15-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250301.303bd80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250303-18975fa
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/toast/.config/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/nix/store/a34d35brxs6kil9i2x9d0srmjawdk1gl-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/a34d35brxs6kil9i2x9d0srmjawdk1gl-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/toast/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/toast/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/toast/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/toast/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/toast/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p4ms99ifadcfc9qm0drysprd7rg82p52-lix-2.93.0-dev-pre20250303-18975fa/share`
 - nixpkgs: `/nix/store/7g9h6nlrx5h1lwqy4ghxvbhb7imm3vcb-source`


### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386899
