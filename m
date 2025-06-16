From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.34.5 -> 0.35.0
Date: Mon, 16 Jun 2025 10:30:27 +0000
Message-ID: <417202.patch.cb7b70540be9@nixpkgs.nixlore.dev>
In-Reply-To: <417202@nixpkgs.nixlore.dev>
References: <417202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417202/commits/cb7b70540be9392e3eba297e21d9b27bab5f1e94
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tilt/package.nix b/pkgs/by-name/ti/tilt/package.nix
index bab53e3d1111..bd43271ff243 100644
--- a/pkgs/by-name/ti/tilt/package.nix
+++ b/pkgs/by-name/ti/tilt/package.nix
@@ -9,13 +9,13 @@ let
       running in development environment and try to serve assets from the
       source tree, which is not there once build completes.
     */
-    version = "0.34.5";
+    version = "0.35.0";
 
     src = fetchFromGitHub {
       owner = "tilt-dev";
       repo = "tilt";
       tag = "v${version}";
-      hash = "sha256-UCQN1DKscBOhta4Ok5ZeqAUQIqbn8G7aLIeYExCqg1o=";
+      hash = "sha256-IXmycwZFeDbCNFtLh126FvVSuugFoElj1TfU5Bdl5rc=";
     };
   };
 
