From: "Anuragh K.P" <36616831+kpanuragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/tools/security/sublist3r/default.nix
Date: Mon, 18 Nov 2024 17:48:35 +0000
Message-ID: <357035.patch.fe6baf45a7f5@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/fe6baf45a7f54c7c4daa0b3932b06037f61cfbcd
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/tools/security/sublist3r/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
index bd4c03b2bc0c..8c7fc7e0a8fa 100644
--- a/pkgs/tools/security/sublist3r/default.nix
+++ b/pkgs/tools/security/sublist3r/default.nix
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Fast subdomains enumeration tool for penetration testers";
     homepage = "https://github.com/aboul3la/Sublist3r";
-    license = licenses.gpl2Oss;
-    maintainers = [ maintainers.kpanuragh ];
+    license = lib.licenses.gpl2Oss;
+    maintainers = with lib.maintainers [ kpanuragh ];
   };
 }
