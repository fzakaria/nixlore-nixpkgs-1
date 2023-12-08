From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge-beta: 120.0.2210.22 -> 120.0.2210.61
Date: Fri, 08 Dec 2023 15:32:36 +0000
Message-ID: <272938.patch.194e8b9d4c7f@nixpkgs.nixlore.dev>
In-Reply-To: <272938@nixpkgs.nixlore.dev>
References: <272938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272938/commits/194e8b9d4c7ff41862faa93abd5131c26a3c0109
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/microsoft-edge/default.nix       | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 51b3d6730862..59e537644f5d 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,20 +1,20 @@
 {
+  dev = import ./browser.nix {
+    channel = "dev";
+    version = "121.0.2256.2";
+    revision = "1";
+    hash = "sha256-3QCyZVuXAUhaMOzD/JQ9ctKesilwyAn6NK6a1mxu3x4=";
+  };
   stable = import ./browser.nix {
     channel = "stable";
-    version = "119.0.2151.72";
+    version = "120.0.2210.61";
     revision = "1";
-    hash = "sha256-thBx/+6thNXXKppA11IOG5EiMx7pA9FA3vSkwa9+F0o=";
+    hash = "sha256-206Yk5CU3nL8cva0ZlK6aLraU8PURyeNL7vw90o3u0E=";
   };
   beta = import ./browser.nix {
     channel = "beta";
-    version = "120.0.2210.22";
-    revision = "1";
-    hash = "sha256-GayVVZbtGLQmmXu+k4wdsD+rPwGiSPHnQwzVYyKWhHM=";
-  };
-  dev = import ./browser.nix {
-    channel = "dev";
-    version = "121.0.2220.3";
+    version = "120.0.2210.61";
     revision = "1";
-    hash = "sha256-M3r+SLp3lQ7oWDYoM7aNZDC5wbMxFZggsu0Iuyyw/cw=";
+    hash = "sha256-XRO/Ry8zKFtBrDqbJsczmhi13XEmTdYMx4z/m/wWX8s=";
   };
 }
