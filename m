From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] substitute{,All,AllFiles}: move to `pkgs/by-name`.
Date: Tue, 02 Apr 2024 17:18:18 +0000
Message-ID: <301002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301002
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

RFC 140 will eventually move everything, but it's nice to move things that can be moved. 

## Things done

- [x] `nixpkgs-review rev HEAD` (did no rebuilds).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/301002
base-commit: 8d5a3b099241f8fce1c66f0f1e1e11e30cf1a8cc
