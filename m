From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] removed line from all-packages
Date: Mon, 10 Mar 2025 13:07:53 +0000
Message-ID: <388679.patch.52b5b5d36076@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/52b5b5d360766be337391e9b696349f7e873b183
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf423c303545..0c29393bed25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13417,8 +13417,6 @@ with pkgs;
     wmClass = "firefox-aurora";
   };
 
-  waterfox = callPackage ../by-name/wa/waterfox { };
-
   librewolf-unwrapped = import ../applications/networking/browsers/librewolf {
     inherit stdenv lib callPackage buildMozillaMach nixosTests;
   };
