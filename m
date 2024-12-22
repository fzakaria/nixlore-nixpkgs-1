From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs Version of prismlauncher can't see libraries located in The mods directory
Date: Sun, 22 Dec 2024 20:55:53 +0000
Message-ID: <367452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367452
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
As near as I can tell the mod mcef downloads or contains operating system and architecture specific libraries. which then places in minecraft/mods/mcef-libraries/os_architecture after that the needed files are loaded using the Java method System.load

## Steps To Reproduce

Steps to reproduce the behavior:

1..Install the star technologies! Modpack from course forge
2.  Launch it.
3.  The game will crash after clicking continue on the enable narrator screen.

## Expected behavior

An instance should be able to load system binaries/libraries located in its own Minecraft folder

## Additional context

Function the mod crashes on https://github.com/CinemaMod/java-cef/blob/d5e3cece98755ff1e5af39261e6a486a5d9adb5d/java/org/cef/CefApp.java#L452

Specific mcef version source code: https://github.com/CinemaMod/mcef/tree/508c82e595c31eeb01e06d7f4b6aec6fa67aa29a

CinemaMod/java-cef is a sub module of mcef

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers

@Minion3665
@Scrumplex
@getchoo

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367452
