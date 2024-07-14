From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] dfhack: 50.13-r2.1 -> 50.13-r3
Date: Sun, 14 Jul 2024 01:19:16 +0000
Message-ID: <326972.patch.bcf1294bfff1@nixpkgs.nixlore.dev>
In-Reply-To: <326972@nixpkgs.nixlore.dev>
References: <326972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326972/commits/bcf1294bfff1c74d8759fc49a225434679e8983f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12789d65591dbb7d73fe6f07b55fbb64cb392baa)
---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 31cc277e770c..cb0e1e529637 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -90,9 +90,9 @@ let
       xmlRev = "980b1af13acc31660dce632f913c968f52e2b275";
     };
     "50.13" = {
-      dfHackRelease = "50.13-r2.1";
-      hash = "sha256-IcjDDZX9YSLzympNc++1Xl85cK/0ASVDvzeNaebYNTQ=";
-      xmlRev = "c5debb15f696c3d1cb3706e2eb201eccef64f61a";
+      dfHackRelease = "50.13-r3";
+      hash = "sha256-WbkJ8HmLT5GdZgDmcuFh+1uzhloKM9um0b9YO//uR7Y=";
+      xmlRev = "f0530a22149606596e97e3e17d941df3aafe29b9";
     };
   };
 
