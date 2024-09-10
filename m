From: "Saturn745" <codeberg.sw1mx@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klipperscreen: 0.3.2 -> 0.4.3
Date: Tue, 10 Sep 2024 06:28:28 +0000
Message-ID: <340939.patch.3197595c5af0@nixpkgs.nixlore.dev>
In-Reply-To: <340939@nixpkgs.nixlore.dev>
References: <340939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340939/commits/3197595c5af00b1e00a52e3193097724eaf09018
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/klipperscreen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/klipperscreen/default.nix b/pkgs/applications/misc/klipperscreen/default.nix
index 5364d090f75d..fea8dbc80e23 100644
--- a/pkgs/applications/misc/klipperscreen/default.nix
+++ b/pkgs/applications/misc/klipperscreen/default.nix
@@ -6,14 +6,14 @@
 , gitUpdater
 }: python3.pkgs.buildPythonApplication rec {
   pname = "KlipperScreen";
-  version = "0.3.2";
+  version = "0.4.3";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "jordanruthe";
     repo = "KlipperScreen";
     rev = "v${version}";
-    hash = "sha256-LweO5EVWr3OxziHrjtQDdWyUBCVUJ17afkw7RCZWgcg=";
+    hash = "sha256-6hMefH9VcNnWhKdQRs7cPVL86LEDRSLaxygmi15HdLI=";
   };
 
   nativeBuildInputs = [
@@ -49,7 +49,7 @@
     description = "Touchscreen GUI for the Klipper 3D printer firmware";
     homepage = "https://github.com/jordanruthe/KlipperScreen";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ cab404 ];
+    maintainers = with maintainers; [ cab404 saturn745 ];
     mainProgram = "KlipperScreen";
   };
 }
