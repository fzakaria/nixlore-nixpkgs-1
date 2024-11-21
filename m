From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Settings commandLineArgs on an overlay for vscode breaks the ability to open files thru the cli with it
Date: Thu, 21 Nov 2024 18:26:32 +0000
Message-ID: <357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357956
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I sometimes open vscode by doing `code $someFile`, and noticed this doesn't work now. I copied the script that launches vscode, removed the cmd line arg I add thru the overlay, and that way it works normally.

## Steps To Reproduce

Steps to reproduce the behavior:

1. create an overlay and add something like "--disable-font-subpixel-positioning" on commandLineArgs
2. try to open file with `code $someFile`
3. new vscode window opens, but no file is ever loaded. Same behavior with folders.

## Expected behavior

Specified file/folders are opened in vscode

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@eadwu @Synthetica9 @JohnRTitor @bobby285271 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357956
