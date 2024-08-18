From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] opentracing-cpp: remove rob from maintainers
Date: Sun, 18 Aug 2024 03:13:51 +0000
Message-ID: <335500.patch.075d9027f7a3@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/075d9027f7a3f6a3d4c7e55a4c9efc0d7776b795
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opentracing-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opentracing-cpp/default.nix b/pkgs/development/libraries/opentracing-cpp/default.nix
index a85aa6d14e46..02703cb13f51 100644
--- a/pkgs/development/libraries/opentracing-cpp/default.nix
+++ b/pkgs/development/libraries/opentracing-cpp/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     description = "C++ implementation of the OpenTracing API";
     homepage = "https://opentracing.io";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ rob ];
+    maintainers = [ ];
   };
 
 }
