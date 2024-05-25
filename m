From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libchewing: add ShamrockLee as a maintainer
Date: Sat, 25 May 2024 09:07:09 +0000
Message-ID: <314538.patch.d680a8aeb0ef@nixpkgs.nixlore.dev>
In-Reply-To: <314538@nixpkgs.nixlore.dev>
References: <314538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314538/commits/d680a8aeb0eff0a891f5dde1eb1a603d37697047
X-GitHub-Login: ShamrockLee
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
