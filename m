From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elkhound: add darwin support
Date: Sat, 11 Jan 2025 01:13:11 +0000
Message-ID: <372808.patch.a343adb3ad25@nixpkgs.nixlore.dev>
In-Reply-To: <372808@nixpkgs.nixlore.dev>
References: <372808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372808/commits/a343adb3ad251c6032df9c4828ef1ef8781c83f5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elkhound/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elkhound/package.nix b/pkgs/by-name/el/elkhound/package.nix
index a5f4b3543fc4..3be9fcced3be 100644
--- a/pkgs/by-name/el/elkhound/package.nix
+++ b/pkgs/by-name/el/elkhound/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://scottmcpeak.com/elkhound/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ peterhoeg ];
-    # possibly works on Darwin
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
