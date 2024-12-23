From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [efitools] EFI binaries do not boot
Date: Mon, 23 Dec 2024 21:34:11 +0000
Message-ID: <367746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367746
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The EFI binaries (`KeyTool.efi` etc) don't boot correctly when used.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Format a USB drive to FAT32 with ESP flag
2. Copy `KeyTool.efi` from Nix store to `/EFI/BOOT/BOOTx64.efi`
3. (Optional) Sign the efi file if needed for secure boot
4. Boot a computer using the USB drive

## Expected behavior

`KeyTool` should launch

## Screenshots

`KeyTool` doesn't launch. It's a black screen with no errors.

## Additional context

I tried download the same file from other distribution, it works.

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@grahamc 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367746
