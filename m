From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal: Update 1.20.0 breaks screensharing
Date: Mon, 17 Mar 2025 02:45:27 +0000
Message-ID: <390558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390558
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Using the xdg-desktop-portal-gnome portal with screensharing no longer functions on Niri with Pipewire 1.4.0 + xdg-desktop-portal 1.20.0. I can't determine which package is at fault here from my quick bisect.

### Steps to reproduce

Install Niri (or another Wayland compositor that supports xdg-desktop-portal-gnome screensharing) and attempt to share the screen (ie with the [gum test](https://mozilla.github.io/webrtc-landing/gum_test.html)).

When pressing "Allow" to screenshare in Firefox, the screenshare instantly ends.

My nix configs are available publicly to test with: https://git.sr.ht/~fd/nix-configs

### Expected behaviour

I expect the screenshare portal popup to appear and allow me to screenshare.

### Screenshots

_No response_

### Relevant log output

N/A

### Additional context

Bisect information: https://paste.sr.ht/~fd/bed20f136ed846bfea1d9e4459495d460d7792e4

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

### Notify maintainers

@jtojnar @K900 

#387894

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390558
