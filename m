From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nile: 1.1.1-unstable-2024-09-05 -> 1.1.2-unstable-2024-09-10
Date: Mon, 16 Sep 2024 13:18:48 +0000
Message-ID: <342304.patch.050a6dd6eb2d@nixpkgs.nixlore.dev>
In-Reply-To: <342304@nixpkgs.nixlore.dev>
References: <342304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342304/commits/050a6dd6eb2d9d35bafb4537073840f74df59b74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/nile/default.nix b/pkgs/games/nile/default.nix
index d5c64f8a696b..ef4009438c72 100644
--- a/pkgs/games/nile/default.nix
+++ b/pkgs/games/nile/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonApplication rec {
   pname = "nile";
-  version = "1.1.1-unstable-2024-09-05";
+  version = "1.1.2-unstable-2024-09-10";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "nile";
-    rev = "aefa5dd9c3a5146669da22317c8e0e3c12665f64";
-    hash = "sha256-wZdiUJH4sGYJqJ7Ssjl+30MiUbXupLzbSpiOU1M/3Fg=";
+    rev = "ff166a84a94e5ef28263478d9b2b58d0e8d55047";
+    hash = "sha256-/C4b8wPKWHGgiheuAN7AvU+KcD5aj5i6KzgFSdTIkNI=";
   };
 
   disabled = pythonOlder "3.8";
