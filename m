From: "anewdi" <anewdi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] papers: Make thumbnailer file point to absolute path
Date: Sun, 08 Sep 2024 23:31:38 +0000
Message-ID: <340625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340625
X-GitHub-Login: anewdi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Allows use with nautilus(bubblewrap) even if installed in home.packages

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340625
base-commit: 159be5db480d1df880a0135ca0bfed84c2f88353
