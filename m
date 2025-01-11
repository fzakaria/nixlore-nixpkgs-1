From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] Fuck
Date: Sat, 11 Jan 2025 17:30:14 +0000
Message-ID: <372991.patch.ccc6968fac4a@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ccc6968fac4a0c64c1df54f6f282409a2072af7f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8fb3f455c8b..7bc43c800de0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14435,7 +14435,7 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  WarThunder = callPackage ../by-name/wa/WarThunder {};
+  WarThunder = callPackage ../by-name/wa/WarThunder/package.nix {};
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
     python = python3;
