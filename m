From: "JustAnotherCodemonkey" <JustAnotherCodemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tenacity does not recognise ffmpeg included
Date: Sat, 14 Dec 2024 08:51:13 +0000
Message-ID: <365138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365138
X-GitHub-Login: JustAnotherCodemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

On attempting to load many audio file types as well as video, Tenacity complains with "Tenacity did not recognize the type of the file {file}. Try installing FFmpeg. For uncompressed files, also try File > Import > Raw Data."

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use `tenacity` from nixpkgs.
2. Attempt to open/import an audio file of a not completely ubiquitous format (for example, opus) or a video file.
3. Get error message.

## Expected behavior

The file is imported successfully and I can see, play, and edit the audio as intended.

## Screenshots

![20241214_00h43m27s_grim](https://github.com/user-attachments/assets/242d0142-0821-466c-abf1-2b7bdf36744c)

## Additional context

I haven't tried many formats but I know it likes ogg but opus is a no-no.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05beta720697.5d67ea6b4b63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@IreneKnapp

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365138
