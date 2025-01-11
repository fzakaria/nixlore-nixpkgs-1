From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] .
Date: Sat, 11 Jan 2025 17:30:17 +0000
Message-ID: <372991.patch.de9bb6f05651@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/de9bb6f05651b8cb2a04bdae3219b0fe32b6612d
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bc43c800de0..991d9851ffce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14435,7 +14435,7 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  WarThunder = callPackage ../by-name/wa/WarThunder/package.nix {};
+  WarThunder = callPackage ../by-name/wa/WarThunder/default.nix {};
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
     python = python3;
