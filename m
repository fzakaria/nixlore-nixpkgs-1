From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] really undoing shell script changes frfr
Date: Tue, 13 Aug 2024 15:08:47 +0000
Message-ID: <334410.patch.06f04c80ad23@nixpkgs.nixlore.dev>
In-Reply-To: <334410@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410/commits/06f04c80ad23d08f26c53454c0f3c2ff4e069bbd
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/query-extension-index.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/azure-cli/query-extension-index.sh b/pkgs/tools/admin/azure-cli/query-extension-index.sh
index ce05dc38deae..8dbd45ce937e 100755
--- a/pkgs/tools/admin/azure-cli/query-extension-index.sh
+++ b/pkgs/tools/admin/azure-cli/query-extension-index.sh
@@ -160,4 +160,4 @@ jq -r \
     --arg extName "${extName:-}" \
     --arg nix "${nix:-}" \
     --arg requirements "${requirements:-}" \
-    "$jqProgram" "${extensionFile}.filtered"
+    "$jqProgram" "${extensionFile}"
