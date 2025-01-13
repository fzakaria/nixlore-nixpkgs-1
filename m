From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odin does not build vendor package box2d
Date: Mon, 13 Jan 2025 11:02:56 +0000
Message-ID: <373413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373413
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

With the 2024-10 (i think?) release Odin added box2d as a vendor package but the Nix package isn't building it so trying to use box2d in an Odin project will just result in a panic telling the user to build it themselves

## Steps to reproduce

Steps to reproduce the behavior:

1. Import "vendor:box2d" in an Odin project, I also have a demo project here: https://github.com/atomicptr/odin-raylib-box2d
2. odin build src (or whatever your project is)

## Expected behavior

Projects including "vendor:box2d" should compile

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250110.130595e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/cginla74w7h4gln9b3mva6l4nmj6gj30-source`

## Notify maintainers

@astavie
@znaniye

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373413
