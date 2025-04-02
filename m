From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] TEST: this is a pull to trigger tests for nixos/modules/services/databases/mysql.nix
Date: Wed, 02 Apr 2025 03:39:44 +0000
Message-ID: <395368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395368
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DONT MERGE!

it is used to get logs for aarch64-linux

to check what's wrong with https://github.com/NixOS/nixpkgs/pull/388978

I suspect that `388978` is just fine and we only hit an timeout because aarch64 is slower than x86 ... but it never was noticed as hydra do build them and has a bigger timeout limit ...

... so please dont close it until ofborg did run for that architecture and produced the desired log :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395368
base-commit: 73568195d9be8a300a9ca17b6bfb7d1d65aed1ae
