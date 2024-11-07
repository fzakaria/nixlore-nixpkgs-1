From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] libchewing: add ShamrockLee as a maintainer
Date: Thu, 07 Nov 2024 12:24:01 +0000
Message-ID: <354218.patch.bad4afb7bbe5@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/bad4afb7bbe5136962a06f731b88775868847c48
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 6c41a2c15c30..a4d5c57826a7 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Intelligent Chinese phonetic input method";
     homepage = "https://chewing.im/";
     license = licenses.lgpl21Only;
-    maintainers = [ maintainers.ericsagnes ];
+    maintainers = with maintainers; [
+      ericsagnes
+      ShamrockLee
+    ];
     platforms = platforms.linux;
   };
 })
