From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualbox: 7.0.10 -> 7.0.12
Date: Wed, 01 Nov 2023 19:26:30 +0000
Message-ID: <264876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264876
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Changelog: https://www.virtualbox.org/wiki/Changelog

The build of virtualbox 7.0.10 with extensions does not work with a kernel newer than 6.4

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264876
base-commit: 9ec80ed610eaaffd7bc1c72d4c24896214aa86ec
