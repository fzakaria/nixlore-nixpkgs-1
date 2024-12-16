From: "Samuel" <60676867+sjhaleprogrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] removed whitespace
Date: Mon, 16 Dec 2024 01:07:26 +0000
Message-ID: <365475.patch.3c659c28cac7@nixpkgs.nixlore.dev>
In-Reply-To: <365475@nixpkgs.nixlore.dev>
References: <365475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365475/commits/3c659c28cac72a29af4f0c5adc8588284841aa1c
X-GitHub-Login: SamuelH98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d0e1a3a4764..235d239f8aa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10665,7 +10665,7 @@ with pkgs;
   qgnomeplatform-qt6 = qt6Packages.callPackage ../development/libraries/qgnomeplatform {
     useQt6 = true;
   };
-  
+
   qwhitesurgtkdecorations-qt6 = callPackage ../by-name/qw/qwhitesurgtkdecorations/package.nix {
     useQt6 = true;
   };
