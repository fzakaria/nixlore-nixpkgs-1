From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] etcd_3_6: init 3.6.0-rc.4
Date: Wed, 30 Apr 2025 15:48:30 +0000
Message-ID: <403093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403093
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_6: init 3.6.0-rc.4

https://github.com/etcd-io/etcd/releases/tag/v3.6.0-rc.4

https://github.com/etcd-io/etcd/blob/main/CHANGELOG/CHANGELOG-3.6.md

Notes:
- This is a pre-release version. But this will automatically update fine once the release version lands. So what we are doing here is scaffolding and testing [package & update script] for it.

CC @dtomvan @offline @cafkafk @illustris

Pending:
- add shell completion

---
GitHub: https://github.com/NixOS/nixpkgs/pull/403093
base-commit: 6033cb0f6c0da76520545296955e6eb7a5c85a67
