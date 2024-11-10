From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pgadmin4: use new yarnBerry3ConfigHook
Date: Sun, 10 Nov 2024 19:53:13 +0000
Message-ID: <355053.patch.5e2366d754d1@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053/commits/5e2366d754d18c39969f0896ff280eecdc62b5c4
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix |    73 +-
 pkgs/tools/admin/pgadmin/update.sh   |    62 +-
 pkgs/tools/admin/pgadmin/yarn.lock   | 11931 -------------------------
 3 files changed, 49 insertions(+), 12017 deletions(-)
 delete mode 100644 pkgs/tools/admin/pgadmin/yarn.lock

[nixlore: this patch is 573796 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/5e2366d754d18c39969f0896ff280eecdc62b5c4.patch
