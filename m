From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unoconv: add meta.mainProgram
Date: Thu, 11 Jul 2024 19:59:18 +0000
Message-ID: <326372.patch.8e6417cdc0ae@nixpkgs.nixlore.dev>
In-Reply-To: <326372@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372/commits/8e6417cdc0aede9caf4aa1b1670d4befbacec5cc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/unoconv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/unoconv/default.nix b/pkgs/tools/text/unoconv/default.nix
index 490b961f9710..81e97d1a13fd 100644
--- a/pkgs/tools/text/unoconv/default.nix
+++ b/pkgs/tools/text/unoconv/default.nix
@@ -34,5 +34,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = platforms.linux;
     maintainers = [ maintainers.bjornfor ];
+    mainProgram = "unoconv";
   };
 }
