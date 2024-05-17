From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Fri, 17 May 2024 23:39:44 +0000
Message-ID: <312549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults to false, but allows users to enable it for machines that aren't on persistently (e.g., laptops, home PCs).

Backport of 2c55e03 (#306909) but using `lib.mdDoc` to be consistent with the rest of the options on this branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/312549
base-commit: f88df4bf25b729d78712c441fb0910f7085e9395
