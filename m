From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ankisyncd: fix for anki 23.10
Date: Thu, 23 Nov 2023 08:35:31 +0000
Message-ID: <269398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269398
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

anki 23.10 broke protocol so this needs an update.

Since upstream is dead we'll replace ankisyncd with anki's built-in server in #261166, but until then let's just update ankisyncd. This updates the anki server to 23.10.1.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269398
base-commit: a1d9ba89366620e16c1221d372e8fb2c68ba6c43
