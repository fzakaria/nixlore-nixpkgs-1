From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cdxgen: add quincepie to maintainers
Date: Mon, 02 Sep 2024 01:00:08 +0000
Message-ID: <338910.patch.107a78f1c07f@nixpkgs.nixlore.dev>
In-Reply-To: <338910@nixpkgs.nixlore.dev>
References: <338910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338910/commits/107a78f1c07f2abfabc72564561c9a386da2f43d
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cdxgen/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cdxgen/default.nix b/pkgs/tools/security/cdxgen/default.nix
index 948cbc9dd7cf..3a6c14ea5f1c 100644
--- a/pkgs/tools/security/cdxgen/default.nix
+++ b/pkgs/tools/security/cdxgen/default.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cdxgen";
     homepage = "https://github.com/CycloneDX/cdxgen";
     license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [
+      dit7ya
+      quincepie
+    ];
   };
 })
