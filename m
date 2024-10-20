From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meilisearch: add bbenno as maintainer
Date: Sun, 20 Oct 2024 11:05:08 +0000
Message-ID: <349995.patch.3af7e9a4c4f5@nixpkgs.nixlore.dev>
In-Reply-To: <349995@nixpkgs.nixlore.dev>
References: <349995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349995/commits/3af7e9a4c4f5f94fd05173214388de3bd63a1596
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 9d83354b6d32..a7e8c7f8cbc0 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -59,7 +59,10 @@ rustPlatform.buildRustPackage {
     homepage = "https://docs.meilisearch.com/";
     changelog = "https://github.com/meilisearch/meilisearch/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ happysalada ];
+    maintainers = with lib.maintainers; [
+      happysalada
+      bbenno
+    ];
     platforms = [
       "aarch64-linux"
       "aarch64-darwin"
