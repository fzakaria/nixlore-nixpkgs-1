From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] algolia-cli: update homepage
Date: Sat, 23 Mar 2024 20:46:46 +0000
Message-ID: <298443.patch.821d20fef020@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/821d20fef0200ba01cd548d879c5b9f46712fe34
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/algolia-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/algolia-cli/default.nix b/pkgs/development/tools/algolia-cli/default.nix
index 7ef189b67fe3..64c7b4d1bfe6 100644
--- a/pkgs/development/tools/algolia-cli/default.nix
+++ b/pkgs/development/tools/algolia-cli/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Algolia’s official CLI devtool";
     mainProgram = "algolia";
-    homepage = "https://algolia.com/doc/tools/cli/";
+    homepage = "https://www.algolia.com/doc/tools/cli/get-started/overview/";
     license = licenses.mit;
     maintainers = [ maintainers.marsam ];
   };
