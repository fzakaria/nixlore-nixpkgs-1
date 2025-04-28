From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: use new yarn-berry_3 fetcher
Date: Mon, 28 Apr 2025 11:54:42 +0000
Message-ID: <402519.patch.f3cef7350027@nixpkgs.nixlore.dev>
In-Reply-To: <402519@nixpkgs.nixlore.dev>
References: <402519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402519/commits/f3cef73500275f7678b0b8f14bcddbfba54995d0
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Yureka <yureka@cyberchaos.dev>
---
 pkgs/tools/admin/pgadmin/default.nix |    56 +-
 pkgs/tools/admin/pgadmin/update.sh   |    73 +-
 pkgs/tools/admin/pgadmin/yarn.lock   | 11858 -------------------------
 3 files changed, 47 insertions(+), 11940 deletions(-)
 delete mode 100644 pkgs/tools/admin/pgadmin/yarn.lock

[nixlore: this patch is 567096 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/update.sh b/pkgs/tools/admin/pgadmin/update.sh
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/f3cef73500275f7678b0b8f14bcddbfba54995d0.patch
