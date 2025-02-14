From: "slavalamp" <slavalamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: martian-mono
Date: Fri, 14 Feb 2025 16:22:15 +0000
Message-ID: <382089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382089
X-GitHub-Login: slavalamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

i have `fonts.packages = with pkgs; [ martial-mono ];` in my system configuratiom

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/289444067

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/hvhizhl9rpi6cijfiv5vshyw37b2xa4w-source.drv':
        likely URL: https://github.com/evilmartians/mono/releases/download/v1.1.0/martian-mono-1.1.0-otf.zip
         specified: sha256-L+T9XxTH7+yFJwhZ8UXAlq3rAkPFn/8dRBoGfbiHuGA=
            got:    sha256-W6ewNtFDS1O1fwoAe27tIgNZn7AAKo965dWkZYzsg+o=
error: 1 dependencies of derivation '/nix/store/waqvms9xmbpldynja1m1rzfhmz93r1sy-martian-mono-1.1.0.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250210.64e75cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/slava/.config/nix/nix.conf:/nix/store/yyjvgd3im48bih71xiaj481fp6hbf8ml-konsole-23.08.5/etc/xdg/nix/nix.conf:/nix/store/ys37gg5id81j9anyh2bgdriwnln5j40c-kio-5.116.0/etc/xdg/nix/nix.conf:/nix/store/83awsy0ncmc5928vj4v2dqx1akxxqyi1-kservice-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/5chgbzywxqpj0fh3mg0vz6fkqag2k46w-kxmlgui-5.116.0-bin/etc/xdg/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/home/slava/.config/kdedefaults/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/nix/store/5i3frmphrhv7mhjrixs1piqk9h9h9rq3-plasma-workspace-6.2.5/etc/xdg/nix/nix.conf:/nix/store/a0c3vx6b8lhwwmy20xw07gqgm9d7gq7k-kglobalacceld-6.2.5/etc/xdg/nix/nix.conf:/nix/store/csczs3h35yhgniyrx1z70263sfbplzp8-baloo-6.10.0/etc/xdg/nix/nix.conf:/home/slava/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/slava/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/slava/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/slava/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ap94bpmm54sknbiciz4lvsq9cvlwv49x-lix-2.91.1/share`
 - channels(slava): `""`
 - nixpkgs: `/nix/store/zbvf6xwri9kvf42xl3vai3mx8jry6ax8-source`


### Notify maintainers

none?
last update was by @r-ryantm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382089
