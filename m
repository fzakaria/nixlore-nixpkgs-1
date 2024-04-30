From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synapse-admin: 0.8.7 -> 0.10.0
Date: Tue, 30 Apr 2024 13:17:38 +0000
Message-ID: <307995.patch.0b9c6ebea977@nixpkgs.nixlore.dev>
In-Reply-To: <307995@nixpkgs.nixlore.dev>
References: <307995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307995/commits/0b9c6ebea9776ee0bec4d9a09595f14209c273aa
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.10.1 is newest but it's using yarn v4 which our yarn fetcher doesn't
understand yet
---
 pkgs/tools/admin/synapse-admin/default.nix  |    19 +-
 pkgs/tools/admin/synapse-admin/package.json |    78 +-
 pkgs/tools/admin/synapse-admin/yarn.lock    | 12045 ++++++------------
 3 files changed, 3768 insertions(+), 8374 deletions(-)

[nixlore: this patch is 730117 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/synapse-admin/default.nix b/pkgs/tools/admin/synapse-admin/default.nix
diff --git a/pkgs/tools/admin/synapse-admin/package.json b/pkgs/tools/admin/synapse-admin/package.json
diff --git a/pkgs/tools/admin/synapse-admin/yarn.lock b/pkgs/tools/admin/synapse-admin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/0b9c6ebea9776ee0bec4d9a09595f14209c273aa.patch
