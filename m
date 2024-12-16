From: "ngasull" <ngasull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Mon, 16 Dec 2024 11:42:20 +0000
Message-ID: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575
X-GitHub-Login: ngasull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Xournal++ throws a cairo error instead of exporting to pdf. The rest of the app works fine. Tested in versions 1.2.4 and 1.2.5 (unstable)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch xournalpp
2. Open from a pdf
3. Export to pdf

## Expected behavior

PDF is generated

## Screenshots

![image](https://github.com/user-attachments/assets/9a8c3ead-7782-4e6e-a71e-b47ff531fc2d)

## Additional context

- AppImage works fine.
- Bug also reported from Flatpak users, see https://github.com/xournalpp/xournalpp/issues/5948

Xournal++ team closed the issue because it's system-dependant. Could there be some missing Cairo prerequisites?

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(ng): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

## Notify maintainers

@sikmir are you experiencing this bug too?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365575
