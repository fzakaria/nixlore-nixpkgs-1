From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgs.test.sanity: add pkgsCross.alpha-unknown-linux-gnu.stdenv
Date: Thu, 18 Jan 2024 08:32:14 +0000
Message-ID: <281726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281726
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Test case to ensure that the fix from

- https://github.com/NixOS/nixpkgs/pull/275631

remains fixed

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281726
base-commit: c0733e0dc69c142423e067cd5b09940f261a2e14
