From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.thunar: 4.20.2 -> 4.20.3
Date: Sat, 17 May 2025 15:09:31 +0000
Message-ID: <408009.patch.9137c96a533f@nixpkgs.nixlore.dev>
In-Reply-To: <408009@nixpkgs.nixlore.dev>
References: <408009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408009/commits/9137c96a533fad989716f7c4e18eb71e919a1d81
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/thunar/-/compare/thunar-4.20.2...thunar-4.20.3
---
 pkgs/desktops/xfce/core/thunar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index 3aaed77d8300..4673cf878abe 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -28,9 +28,9 @@ let
   unwrapped = mkXfceDerivation {
     category = "xfce";
     pname = "thunar";
-    version = "4.20.2";
+    version = "4.20.3";
 
-    sha256 = "sha256-tuINIJ5r1BXAUJxlmLiYe2z3AFGkXqbITJBskSx5D4s=";
+    sha256 = "sha256-YOh7tuCja9F2VvzX+QqsKHJfebXWbhLqvcraq6PBOGo=";
 
     nativeBuildInputs =
       [
