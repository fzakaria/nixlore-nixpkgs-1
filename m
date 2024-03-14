From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Avoid `lib.or` in `pkgs/build-support/writers/`
Date: Thu, 14 Mar 2024 21:14:18 +0000
Message-ID: <295982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295982
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`lib.or` is a strange function in these uses. We should just use `||` instead. 

## Things done

- [x] Tested, as applicable:
  - [x] `nix-build -A tests.writers`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295982
base-commit: f4429fde23e1fb20ee27f264e74c28c619d2cebb
