From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.tlsh: refator meta
Date: Fri, 27 Sep 2024 03:10:43 +0000
Message-ID: <344783.patch.ab7c2bf24d01@nixpkgs.nixlore.dev>
In-Reply-To: <344783@nixpkgs.nixlore.dev>
References: <344783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344783/commits/ab7c2bf24d01266908372382f72605f907fd1f49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index afe2315b8751..ceaea06ebd74 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Trend Micro Locality Sensitive Hash";
     homepage = "https://tlsh.org/";
+    changelog = "https://github.com/trendmicro/tlsh/releases/tag/${version}";
     license = licenses.asl20;
-    platforms = platforms.unix;
   };
 }
