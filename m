From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LiveISO Fails to Boot
Date: Sat, 28 Jun 2025 21:00:23 +0000
Message-ID: <420851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420851
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Booting NixOS LiveISO fails on HP Pavilion H8-1030. It gets past the Grub bootloader, then loads kernel and initrd, then the system reboots. (See video under screenshots)

LinuxMint LiveISO will boot fully without issue on this same machine. (No need for compatibility mode)

### Steps to reproduce

1. dd iso to usb stick
2. move usb stick to HP machine
3. boot HP Pavilion H8-1030 machine

### Expected behaviour

Boot NixOS

### Screenshots

https://github.com/user-attachments/assets/0903492e-9fc5-45ed-bfa7-657441abc043


### Relevant log output

```console

```

### Additional context

I checksum verified the ISOs, and I tried booting Both graphical And minimal ISO on this machine. I have tried booting with all available boot options: CopytoRam, No modesetting, Debug Console Output, Disable display-manager

All fail to Boot in the same way.

### System metadata

nixos-minimal-25.05.804936.a676066377a2-x86_64-linux.iso
nixos-graphical-25.05.804113.6c64dabd3aa8-x86_64-linux.iso

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/420851
