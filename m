From: "hampgoodwin" <hampgoodwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aida-x: add maintainer
Date: Wed, 13 Mar 2024 03:29:16 +0000
Message-ID: <295513.patch.b10a1d9b2130@nixpkgs.nixlore.dev>
In-Reply-To: <295513@nixpkgs.nixlore.dev>
References: <295513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295513/commits/b10a1d9b213017e5269f83b69b90d6b9590cf9f3
X-GitHub-Login: hampgoodwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aida-x/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/aida-x/package.nix b/pkgs/by-name/ai/aida-x/package.nix
index 17cbc38530dd..29606484d028 100644
--- a/pkgs/by-name/ai/aida-x/package.nix
+++ b/pkgs/by-name/ai/aida-x/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/AidsDSP/AIDA-X";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ hampgoodwin ];
   };
 
   # Dependencies
