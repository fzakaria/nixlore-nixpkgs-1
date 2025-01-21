From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabridge: misbehaving plugins
Date: Tue, 21 Jan 2025 08:11:10 +0000
Message-ID: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Plugins that used to work just fine are now misbehaving. 

Rolling Sampler: Drag and Drop no longer works.(EDIT: It seems to work I just had it pointed to a folder with bad permissions)
MIDI CAP: No longer allow me to interact with the window.
Minimal Audio Plugins: The GUI does not align with mouse clicks(possibly why MIDI CAP doesn't work).  Clicking on the top left of the GUI activates a button on a completely different part of the GUI.
Reason Rack: The plugin window is now black even though DXVK is installed(it used to work just fine).


### Steps to reproduce

These plugins used to have no issues! Using multiple versions of Bitwig and WINE makes no difference. 

### Expected behaviour

Functionality above to work.

### Screenshots

_No response_

### Relevant log output

```console
I'm not sure what logs I may need or how to gather the relevant ones.
```

### Additional context

I'm using Wayland.
I haven't used a different version of Yabridge.
I used Bitwigs newest beta 5.3b5 and the latest public version 5.2.7.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.65-rt47, NixOS, 25.05 (Warbler), 25.05.git.bb360ca74M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@kira-bruneau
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375460
