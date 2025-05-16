From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer: crashes when clicking on "Chat"
Date: Fri, 16 May 2025 09:01:27 +0000
Message-ID: <407563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407563
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I installed `teamviewer` via the module and chose the newer teamviewer package from unstable (the rest of my NixOS is 24.11). I can connect to other devices via Id. But when I click on the chat button, the client crashes.

Possibly related: The address book doesn't work properly.

### Steps to reproduce

1. Start teamviewer
2. Log in
3. Click on the chat button

### Expected behaviour

No crash

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.20250319.b75693f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/turion/.config/nix/nix.conf:/nix/store/g513r2k28gvn5kznpqybb2h9jjiy6gb4-konsole-23.08.5/etc/xdg/nix/nix.conf:/nix/store/pkmvhqq7h4akmg1hmmh18likimzg8a02-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/qmnv9qinf869qriy6ch474jcmiv1q548-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/val7jl1dhipm5h33sa0zgng8852q76a6-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/li9x98wqqifr3lc6hhi59yw7fb5wvqi6-plasma-workspace-5.27.11.1/etc/xdg/nix/nix.conf:/nix/store/sn9vhxc5dnxq2l90i6hdk17ifb4cfrnv-kdelibs4support-5.116.0/etc/xdg/nix/nix.conf:/nix/store/d1lsjw2hdypw51dp8zxvmbc9d3d5l0vs-baloo-5.116.0/etc/xdg/nix/nix.conf:/nix/store/qmnv9qinf869qriy6ch474jcmiv1q548-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/pkmvhqq7h4akmg1hmmh18likimzg8a02-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/val7jl1dhipm5h33sa0zgng8852q76a6-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/home/turion/.config/kdedefaults/nix/nix.conf:/nix/store/li9x98wqqifr3lc6hhi59yw7fb5wvqi6-plasma-workspace-5.27.11.1/etc/xdg/nix/nix.conf:/nix/store/sn9vhxc5dnxq2l90i6hdk17ifb4cfrnv-kdelibs4support-5.116.0/etc/xdg/nix/nix.conf:/nix/store/d1lsjw2hdypw51dp8zxvmbc9d3d5l0vs-baloo-5.116.0/etc/xdg/nix/nix.conf:/nix/store/qmnv9qinf869qriy6ch474jcmiv1q548-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/pkmvhqq7h4akmg1hmmh18likimzg8a02-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/val7jl1dhipm5h33sa0zgng8852q76a6-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/turion/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/turion/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/turion/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rbgz8k2289gz06xfxy7k7bc58i4dxxvc-lix-2.91.1/share`
 - nixpkgs: `/nix/store/xnws56qm6sg7yc7dbw62c1y24s9jhcpf-source`


### Notify maintainers

@jagajaga @jraygauthier @gador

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407563
