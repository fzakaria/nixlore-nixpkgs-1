From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: 256.7 -> 256.8
Date: Sat, 16 Nov 2024 05:06:33 +0000
Message-ID: <356365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356365
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Changes
https://github.com/systemd/systemd/compare/v256.7...v256.8

# Tests
The switchTest, systemd-journal, and systemd-journal-upload tests all pass. The systemd-journal-gateway test is already broken due to https://github.com/NixOS/nixpkgs/pull/297870.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/356365
base-commit: 3a02421002e895fa6d525e3a222ca2e1f702c106
