From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dialect: add foo-dogsquared and remove linsui in meta.maintainers
Date: Mon, 11 Dec 2023 03:55:09 +0000
Message-ID: <273475.patch.0dce92f856d6@nixpkgs.nixlore.dev>
In-Reply-To: <273475@nixpkgs.nixlore.dev>
References: <273475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273475/commits/0dce92f856d622110b4bcda2201955dd5e3f5769
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dialect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
index aaa83b14d30a..a9dc13e26be2 100644
--- a/pkgs/applications/misc/dialect/default.nix
+++ b/pkgs/applications/misc/dialect/default.nix
@@ -74,7 +74,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/dialect-app/dialect";
     description = "A translation app for GNOME";
-    maintainers = with maintainers; [ linsui ];
+    maintainers = with maintainers; [ foo-dogsquared ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
