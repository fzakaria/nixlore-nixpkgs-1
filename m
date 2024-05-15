From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/garage: drop replication_mode setting"
Date: Wed, 15 May 2024 07:52:13 +0000
Message-ID: <311872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311872
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#309643

Broke the NixOS test

```
node4 # [   16.586440] garage[858]: Error: TOML decode error: TOML parse error at line 3, column 20
node4 # [   16.588235] garage[858]:   |
node4 # [   16.588473] garage[858]: 3 | replication_mode = 3
node4 # [   16.588802] garage[858]:   |                    ^
node4 # [   16.589127] garage[858]: invalid type: integer `3`, expected a string

---
GitHub: https://github.com/NixOS/nixpkgs/pull/311872
base-commit: 6278ba4ea9ced7a7c1a304040cd9d735c7e2ffa8
