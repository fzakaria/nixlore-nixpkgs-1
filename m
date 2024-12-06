From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jprofiler: remove catap as maintainer
Date: Fri, 06 Dec 2024 00:17:01 +0000
Message-ID: <362251.patch.e97245686865@nixpkgs.nixlore.dev>
In-Reply-To: <362251@nixpkgs.nixlore.dev>
References: <362251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362251/commits/e97245686865ba9357fba8773767a1be6af142c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdd6102925f3c802a5b5b2cc39e6e730af843f03)
---
 pkgs/development/tools/java/jprofiler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
index 3e86ea7b702a..25a93b099626 100644
--- a/pkgs/development/tools/java/jprofiler/default.nix
+++ b/pkgs/development/tools/java/jprofiler/default.nix
@@ -23,7 +23,7 @@ let
     '';
     homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
     license = licenses.unfree;
-    maintainers = with maintainers; [ catap ];
+    maintainers = with maintainers; [ ];
   };
 
   src = if stdenv.hostPlatform.isLinux then fetchurl {
