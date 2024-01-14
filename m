From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python311Packages.gql: 3.4.1 -> 3.6.0b0"
Date: Sun, 14 Jan 2024 11:48:05 +0000
Message-ID: <280918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280918
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#279783

A lot of packages don't support `graphql-core` > 3.2.x at the moment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280918
base-commit: 9d57ca6508117b604029b3944526c51ebb61a209
