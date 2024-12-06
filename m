From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] postfixadmin: 3.3.13 -> 3.3.15
Date: Fri, 06 Dec 2024 17:45:41 +0000
Message-ID: <362517.patch.5c7aeca65a54@nixpkgs.nixlore.dev>
In-Reply-To: <362517@nixpkgs.nixlore.dev>
References: <362517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362517/commits/5c7aeca65a54ce6a737d84506e45b7fbebd42a91
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfixadmin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
index f2a35ce0fba2..4842147761ea 100644
--- a/pkgs/by-name/po/postfixadmin/package.nix
+++ b/pkgs/by-name/po/postfixadmin/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "postfixadmin";
-  version = "3.3.13";
+  version = "3.3.15";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-46bc34goAcRvaiyW7z0AvIcd8n61TL6vgLQ+y7nNKBQ=";
+    sha256 = "sha256-dKdJS9WQ/pPYITP53/Aynls8ZgVF7tAqL9gQEw+u8TM=";
   };
 
   installPhase = ''
