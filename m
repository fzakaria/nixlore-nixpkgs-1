From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-encryption-sdk-cli: 4.1.0 -> 4.2.0
Date: Sun, 15 Sep 2024 21:52:07 +0000
Message-ID: <342154.patch.6afd91d69de4@nixpkgs.nixlore.dev>
In-Reply-To: <342154@nixpkgs.nixlore.dev>
References: <342154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342154/commits/6afd91d69de42349b86e326f358a8686d6219bd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/aws-encryption-sdk-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix b/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix
index c218831b7ae8..5fab6fe34ea4 100644
--- a/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix
+++ b/pkgs/tools/admin/aws-encryption-sdk-cli/default.nix
@@ -25,12 +25,12 @@ in
 
 localPython.pkgs.buildPythonApplication rec {
   pname = "aws-encryption-sdk-cli";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OCbt0OkDVfpzUIogbsKzaPAle2L6l6N3cmZoS2hEaSM=";
+    hash = "sha256-gORrscY+Bgmz2FrKdSBd56jP0yuEklytMeA3wr8tTZU=";
   };
 
   build-system = with localPython.pkgs; [
