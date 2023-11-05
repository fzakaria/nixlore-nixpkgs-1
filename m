From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electrs: 0.9.13 -> 0.10.1
Date: Sun, 05 Nov 2023 10:38:04 +0000
Message-ID: <265635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265635
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pkg now uses rocksdb 7.10.2, the latest 7.x release.
The [electrs dev docs](https://github.com/romanz/electrs/blob/master/doc/install.md) recommend using version 7.8.3, probably because this was the latest version of the rocksdb Debian package at the time of writing.

But rocksdb 7.10.2 works fine:
- All electrs unit tests succeed
- Per the release notes, 7.10.2 contains no breaking changes
- I've updated the electrs instance on https://nixbitcoin.org to this pkg, with no issues

## Things done
- [x] built on `x86_64-linux`
- [x] manually tested on `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265635
base-commit: 81baa4d39b7cc7c790269ccccbb7e08bd6f52e7a
