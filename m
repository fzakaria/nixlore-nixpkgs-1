From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] arguments: change license to gpl2Plus
Date: Thu, 14 Mar 2024 21:58:30 +0000
Message-ID: <295997.patch.4534862f7c5a@nixpkgs.nixlore.dev>
In-Reply-To: <295997@nixpkgs.nixlore.dev>
References: <295997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295997/commits/4534862f7c5afcbeb363e811f7d1b7e32c3bc2f2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found at https://github.com/BIC-MNI/arguments/blob/master/src/arguments.cpp
---
 pkgs/development/libraries/arguments/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/arguments/default.nix b/pkgs/development/libraries/arguments/default.nix
index bacb7662386e..524e00dc5a76 100644
--- a/pkgs/development/libraries/arguments/default.nix
+++ b/pkgs/development/libraries/arguments/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     description = "Library for argument handling for MINC programs";
     maintainers = with maintainers; [ bcdarwin ];
     platforms = platforms.unix;
-    license   = licenses.free;
+    license   = licenses.gpl2Plus;
   };
 }
