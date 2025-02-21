From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qscintilla: remove unused input
Date: Fri, 21 Feb 2025 16:13:52 +0000
Message-ID: <383983.patch.ee804fbdb27a@nixpkgs.nixlore.dev>
In-Reply-To: <383983@nixpkgs.nixlore.dev>
References: <383983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383983/commits/ee804fbdb27a98456c4c005971c62c1bead24050
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qscintilla/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index d847fb53c3bf..5456aa0811e2 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -7,7 +7,6 @@
   qtmacextras ? null,
   qmake,
   fixDarwinDylibNames,
-  darwin,
 }:
 
 stdenv.mkDerivation rec {
