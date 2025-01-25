From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: agi: fails to load `swt`
Date: Sat, 25 Jan 2025 13:13:37 +0000
Message-ID: <376697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376697
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Fails to load `swt`.

### Steps to reproduce

Install and try to run `pkgs.agi`.

### Expected behaviour

Android GPU Inspector (AGI) should run.

### Screenshots

_No response_

### Relevant log output
```console
bitscoper@Bitscoper-WorkStation ~ [SIGINT]> agi
Starting /nix/store/fvvrs66f430kk0ns48ysm029h4z7spac-openjdk-21.0.5+11/bin/java /nix/store/qpp315c8kj1vq8g1scy5jinmfnficrr0-agi-3.3.1/lib/gapic.jar
SWT OS.java Error: Failed to load swt-pi3, loading swt-pi4 as fallback.
Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons: 
	no swt-pi4-gtk-4952r11 in java.library.path: /etc/sane-libs:/nix/store/2m1h9jygpzsvlj7a4xj2ry64zafxk2i4-pipewire-1.2.7-jack/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4-gtk in java.library.path: /etc/sane-libs:/nix/store/2m1h9jygpzsvlj7a4xj2ry64zafxk2i4-pipewire-1.2.7-jack/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4 in java.library.path: /etc/sane-libs:/nix/store/2m1h9jygpzsvlj7a4xj2ry64zafxk2i4-pipewire-1.2.7-jack/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	Can't load library: /home/bitscoper/.swt/lib/linux/x86_64/libswt-pi4-gtk-4952r11.so
	Can't load library: /home/bitscoper/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
	Can't load library: /home/bitscoper/.swt/lib/linux/x86_64/libswt-pi4.so

	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:346)
	at org.eclipse.swt.internal.Library.loadLibrary(Library.java:255)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:97)
	at org.eclipse.swt.widgets.Scrollable.<clinit>(Scrollable.java:46)
	at com.google.gapid.Main.<clinit>(Main.java:249)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 25.05 (Warbler), 25.05beta742845.0aa475546ed2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"android-nixpkgs, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@kashw2

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376697
