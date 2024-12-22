From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.ImageExifTool: missing Brotli support
Date: Sun, 22 Dec 2024 11:18:44 +0000
Message-ID: <367350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367350
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

exiftool is missing `IO::Uncompress::Brotli`. This means it can't read Brotli-compressed metadata, as is the case in e.g. JPEG XL.

## Steps To Reproduce

Steps to reproduce the behavior:

1. run `exiftool` on a JPEG XL file with XMP metadata
```
$ exiftool test.jxl 
[...]
Warning                         : Install IO::Uncompress::Brotli to decode Brotli-compressed metadata
[...]
```
## Expected behavior
exiftool should be able to read Brotli-compressed metadata.

## Screenshots

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4, NixOS, 25.05 (Warbler), 25.05beta721821.3566ab724667`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers
@kiloreux
@anthonyroussel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367350
