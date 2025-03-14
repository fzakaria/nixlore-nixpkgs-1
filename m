From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] akkoma-admin-fe: remove unnecessary Node.js version pin
Date: Fri, 14 Mar 2025 14:35:17 +0000
Message-ID: <389844.patch.0c7fe139f1a6@nixpkgs.nixlore.dev>
In-Reply-To: <389844@nixpkgs.nixlore.dev>
References: <389844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389844/commits/0c7fe139f1a6e6f6388d6b9a159e97b3fa378655
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c9019ef7e83..1b2e2f135c14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -932,8 +932,6 @@ with pkgs;
   };
 
   akkoma-admin-fe = callPackage ../by-name/ak/akkoma-admin-fe/package.nix {
-    nodejs = nodejs_18;
-    yarn = yarn.override { nodejs = nodejs_18; };
     python3 = python311;
   };
 
