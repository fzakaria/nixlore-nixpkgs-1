From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitignore: ignore tags file
Date: Sat, 02 Mar 2024 22:10:39 +0000
Message-ID: <292897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292897
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

It's super useful using `nix-doc tags .` to [generate tags for nixpkgs](https://jade.fyi/blog/finding-functions-in-nixpkgs/), but these should never be checked in. Let's encode that in `.gitignore`.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292897
base-commit: 1024f715b8724cc5135e4aab8cc0e7aef0424d6c
