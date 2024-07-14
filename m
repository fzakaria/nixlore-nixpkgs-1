From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] dfhack: 50.13-r1.1 -> 50.13-r2.1
Date: Sun, 14 Jul 2024 20:47:03 +0000
Message-ID: <327204.patch.81ab3870da2b@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/81ab3870da2b156b181a1c899f8278af20006758
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 96a5dac52540..31cc277e770c 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -90,9 +90,9 @@ let
       xmlRev = "980b1af13acc31660dce632f913c968f52e2b275";
     };
     "50.13" = {
-      dfHackRelease = "50.13-r1.1";
-      hash = "sha256-FiXanXflszTr4ogz+EoDAUxzE2U9ODeZIJJ1u6Xm4Mo=";
-      xmlRev = "3507715fd07340de5a6c47064220f6e17343e5d5";
+      dfHackRelease = "50.13-r2.1";
+      hash = "sha256-IcjDDZX9YSLzympNc++1Xl85cK/0ASVDvzeNaebYNTQ=";
+      xmlRev = "c5debb15f696c3d1cb3706e2eb201eccef64f61a";
     };
   };
 
