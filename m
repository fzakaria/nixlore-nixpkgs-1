From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chez-mit: mark as broken
Date: Thu, 16 May 2024 17:27:55 +0000
Message-ID: <312269.patch.dcbcaeaa1a22@nixpkgs.nixlore.dev>
In-Reply-To: <312269@nixpkgs.nixlore.dev>
References: <312269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312269/commits/dcbcaeaa1a222c27a20c66eaba1ff8ae9ab4b164
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/chez-modules/chez-mit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/chez-modules/chez-mit/default.nix b/pkgs/development/chez-modules/chez-mit/default.nix
index c942ec50527b..285ee7f14ec9 100644
--- a/pkgs/development/chez-modules/chez-mit/default.nix
+++ b/pkgs/development/chez-modules/chez-mit/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/fedeinthemix/chez-mit/";
     maintainers = [ maintainers.jitwit ];
     license = licenses.gpl3Plus;
+    broken = true;
   };
 
 }
