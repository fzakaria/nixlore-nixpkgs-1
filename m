From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] duplicati: add bot-wxt1221 as maintainers
Date: Fri, 06 Sep 2024 13:03:42 +0000
Message-ID: <340085.patch.83d27c3878f8@nixpkgs.nixlore.dev>
In-Reply-To: <340085@nixpkgs.nixlore.dev>
References: <340085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340085/commits/83d27c3878f875d96fbcbe738f3731be3cd88ddb
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 4a6f9879976a..3576048d6a62 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "Free backup client that securely stores encrypted, incremental, compressed backups on cloud storage services and remote file servers";
     homepage = "https://www.duplicati.com/";
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ nyanloutre ];
+    maintainers = with maintainers; [ nyanloutre bot-wxt1221 ];
     platforms = platforms.all;
   };
 }
