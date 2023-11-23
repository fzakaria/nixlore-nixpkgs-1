From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pgadmin: 7.8 -> 8.0
Date: Thu, 23 Nov 2023 12:11:42 +0000
Message-ID: <269432.patch.5beb818e319d@nixpkgs.nixlore.dev>
In-Reply-To: <269432@nixpkgs.nixlore.dev>
References: <269432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269432/commits/5beb818e319da0d81c5a04ec6e680a420cb9fd54
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_8_0.html

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix |   70 +-
 pkgs/tools/admin/pgadmin/yarn.lock   | 3854 +++++++++++++++++---------
 2 files changed, 2532 insertions(+), 1392 deletions(-)

[nixlore: this patch is 307477 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/5beb818e319da0d81c5a04ec6e680a420cb9fd54.patch
