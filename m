From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg figlet: set meta.mainProgram
Date: Wed, 21 Aug 2024 17:05:31 +0000
Message-ID: <336361.patch.bac89d7a86cc@nixpkgs.nixlore.dev>
In-Reply-To: <336361@nixpkgs.nixlore.dev>
References: <336361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336361/commits/bac89d7a86ccf210bad8429cc9be11130d9fefaf
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/figlet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/figlet/default.nix b/pkgs/tools/misc/figlet/default.nix
index 746def80c6d9..23820ae31292 100644
--- a/pkgs/tools/misc/figlet/default.nix
+++ b/pkgs/tools/misc/figlet/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.figlet.org/";
     license = lib.licenses.afl21;
     maintainers = with lib.maintainers; [ ehmry ];
+    mainProgram = "figlet";
     platforms = lib.platforms.unix;
   };
 }
