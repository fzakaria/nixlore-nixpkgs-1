From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-desktop: unlock with pin, sync notification and font size are problematic
Date: Sun, 02 Feb 2025 20:54:21 +0000
Message-ID: <378931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378931
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

1. Unlock with pin saves when first set, but auto disables itself randomly despite unchecking the box that sets it to disable upon restart. I do occasionally receive a KDE wallet alert about an application misbehaving, which could be related to this, as they both started occurring around the same time.

2. When I click file and then sync, the notification that appears in the top right corner is not readable. This was not a problem in earlier versions, but has begun to occur on this new version. I have corresponded with users on other distros such as Arch, and they do not have this same issue with this newer re-designed version.

3. The font zoom setting seems to be unstable. When I set it to a specific size using the view menu, it will often resize much smaller and won't remain on the size I set it to.

### Steps to reproduce

1. Set unlock with pin, uncheck the box that instructs it to reset on system restart and wait a few days with system restarts in between.

2. Click file, then sync and pay attention to the notification that appears in the top right corner of the application window.

3. Click view on the application window and change the zoom in size, then go about your business and see if it remains set after some time.

### Screenshots

![Image](https://github.com/user-attachments/assets/b89ee864-2fba-4e81-8dac-cb46d53f1631)

![Image](https://github.com/user-attachments/assets/d12dbb29-17db-40b3-b60b-45dbcdf07edd)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05beta746337.3a228057f5b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@amarshall 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378931
