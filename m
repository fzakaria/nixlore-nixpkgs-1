From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simulide_1_1_0: 1.1.0-RC1 -> 1.1.0-SR0
Date: Mon, 25 Mar 2024 10:36:52 +0000
Message-ID: <298891.patch.a0b4504aeeaa@nixpkgs.nixlore.dev>
In-Reply-To: <298891@nixpkgs.nixlore.dev>
References: <298891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298891/commits/a0b4504aeeaa0b4989606f8e03430d09693ba7bd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/simulide/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
index b8ad61f75285..8a86cd8edcd1 100644
--- a/pkgs/applications/science/electronics/simulide/default.nix
+++ b/pkgs/applications/science/electronics/simulide/default.nix
@@ -123,11 +123,11 @@ in
 
   simulide_1_1_0 = generic rec {
     version = "1.1.0";
-    release = "RC1";
-    rev = "1912";
+    release = "SR0";
+    rev = "1913";
     src = fetchbzr {
       url = "https://code.launchpad.net/~arcachofo/simulide/1.1.0";
-      sha256 = "sha256-bgRAqt7h2LtU2Ze6Jiz8APhyPcV15v4ofxIilIeZV9E=";
+      sha256 = "sha256-iGlYSgLXIEIkWldTX7Uov93MxQegSZS6rC6HNVruT3I=";
       inherit rev;
     };
   };
