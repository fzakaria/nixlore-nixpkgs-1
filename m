From: "MichaelMcDonnell" <MichaelMcDonnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installer/cd-dvd: UEFI boot doesn't work
Date: Thu, 27 Mar 2025 15:31:51 +0000
Message-ID: <393759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393759
X-GitHub-Login: MichaelMcDonnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The NixOS ISO image doesn't work with GPT (UEFI ) boot. Legacy MBR (BIOS) boot works. My Framework 13 AMD laptop only supports GPT boot which means I cannot install NixOS with the ISO image. I tested the images using Boxes in Gnome. It only boots in Boxes if I select BIOS and not UEFI.

### Steps to reproduce

1. Download one of the NixOS ISO images from the [website](https://nixos.org/download/#nixos-iso).
2. Open Gnome Boxes virtual machine manager.
3. Click the plus icon in the upper left.
4. Click "Install from File".
5. Select the downloaded NixOS ISO image and click "Open".
6. Click the UEFI button to switch to GPT boot instead of MBR (BIOS).
7. Notice that the ISO image doesn't boot.
8. Repeat the steps but keep the BIOS (MBR) option and see it boots fine.

### Expected behaviour

The NixOS ISO boots on a UEFI system

### Screenshots

![Image](https://github.com/user-attachments/assets/13137c05-e78f-4de0-9b8d-33321c66ee55)

### Relevant log output

```console

```

### Additional context

I think it might be a regression since there is a [guide for installing NixOS on the Framework laptop](https://community.frame.work/t/nixos-on-framework-laptop-13/31426) that says to use the ISO image.

I'm learning Nix and NixOS so please have some patience with me.

### System metadata

I don't have Nix installed yet because of SELinux issue on Fedora 41. I was hoping to switch to NixOS.

### Notify maintainers

@mweinelt @ElvishJerricco @wolfgangwalther @Aleksanaa @samueldr  (Sorry, I couldn't figure out who the maintainers are).

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393759
