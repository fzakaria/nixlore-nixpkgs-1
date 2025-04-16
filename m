From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] forgejo: point to `forgejo-lts` while waiting for Forgejo v12
Date: Wed, 16 Apr 2025 22:03:12 +0000
Message-ID: <399322.patch.eea359794eb0@nixpkgs.nixlore.dev>
In-Reply-To: <399322@nixpkgs.nixlore.dev>
References: <399322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399322/commits/eea359794eb02b79069c085b201b486409e618b2
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/package.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index f2cc87fe1fe3..26d62dc48bd8 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,11 +1 @@
-import ./generic.nix {
-  version = "10.0.3";
-  hash = "sha256-bt1lgp6UiZeiZiIN3vZZbUygHVX1lEE5uOkPXrjk68o=";
-  npmDepsHash = "sha256-e3SE6cu1xCBdoMRqp2Gcjcay/EwjF+bTdPOlpL1STvw=";
-  vendorHash = "sha256-b3+zxsKRylgfdW0Yiz0QryObMKdtiMCt0hB3DtAGFrQ=";
-  lts = false;
-  nixUpdateExtraArgs = [
-    "--override-filename"
-    "pkgs/by-name/fo/forgejo/package.nix"
-  ];
-}
+{ forgejo-lts }: forgejo-lts
