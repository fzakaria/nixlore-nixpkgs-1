From: "Elliot Speck" <11192354+Arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] burpsuite: remove arcayr from maintainers
Date: Fri, 21 Jun 2024 04:08:14 +0000
Message-ID: <321416.patch.d2a0c8542282@nixpkgs.nixlore.dev>
In-Reply-To: <321416@nixpkgs.nixlore.dev>
References: <321416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321416/commits/d2a0c85422826b42a0acf4bf5cf1c94b4401beb6
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index bc3ab38b7484..a234ad577d84 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -85,7 +85,7 @@ buildFHSEnv {
     license = licenses.unfree;
     platforms = jdk.meta.platforms;
     hydraPlatforms = [ ];
-    maintainers = with maintainers; [ arcayr bennofs ];
+    maintainers = with maintainers; [ bennofs ];
     mainProgram = "burpsuite";
   };
 }
