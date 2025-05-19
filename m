From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: monitor
Date: Mon, 19 May 2025 17:49:30 +0000
Message-ID: <408811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408811
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- `nix build nixpkgs/nixos-unstable#monitor`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/298083797

### Relevant log output

```console
../src/Resources/Hwmon/HwmonTemperature.vala:6.1-6.46: error: Compact class `Monitor.HwmonTemperature' cannot inherit from non-compact class `GLib.Object'
../src/Resources/CPUCache.vala:4.1-4.38: error: Compact class `Monitor.CPUCache' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Storage/Volume.vala:2.1-2.36: error: Compact class `Monitor.Volume' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Hwmon/HwmonVoltage.vala:5.1-5.42: error: Compact class `Monitor.HwmonVoltage' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Hwmon/HwmonFrequency.vala:5.1-5.44: error: Compact class `Monitor.HwmonFrequency' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Hwmon/HwmonFan.vala:5.1-5.38: error: Compact class `Monitor.HwmonFan' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Hwmon/HwmonPWM.vala:5.1-5.38: error: Compact class `Monitor.HwmonPWM' cannot inherit from non-compact class `GLib.Object'
../src/Resources/Hwmon/HwmonPower.vala:5.1-5.40: error: Compact class `Monitor.HwmonPower' cannot inherit from non-compact class `GLib.Object'
Compilation failed: 8 error(s), 1 warning(s)
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/zyyy0klbpllgzqcvgzqbcl1rz39q3x72-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-zen1, NixOS, 25.05 (Warbler), 25.05.20250516.2e1496b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiskae/.config/nix/nix.conf:/nix/store/26c1lcn2dk7mngm7670y2f0vrmw7ms5g-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/ggkrpa2ldapy07da4m4pl02w3m1isvci-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/nix/store/26c1lcn2dk7mngm7670y2f0vrmw7ms5g-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/z3g4dwarljcs8d8fy94aqg5jcl37wd4k-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/ggkrpa2ldapy07da4m4pl02w3m1isvci-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/kiskae/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiskae/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiskae/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiskae/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7wv7x01fjp05n40yb263wlrm0hvhzbyn-lix-2.93.0/share`
 - nixpkgs: `/nix/store/zyyy0klbpllgzqcvgzqbcl1rz39q3x72-source`

### Notify maintainers

@xiorcale @davidak @bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/408811
