From: "yuannan" <1994977-yuannan@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion-app: 0.0.19-unstable-2025-02-20 -> 0.0.20-unstable-2025-04-01
Date: Tue, 01 Apr 2025 22:21:23 +0000
Message-ID: <395316.patch.2fd262d36e69@nixpkgs.nixlore.dev>
In-Reply-To: <395316@nixpkgs.nixlore.dev>
References: <395316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395316/commits/2fd262d36e6936ff7371432e52c68bcdd736baad
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 86ea88b54618..911ee6f4b56c 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -8,13 +8,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.19-unstable-2025-02-20";
+  version = "0.0.20-unstable-2025-04-01";
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "43f2ad0ea67b69f509a0c5f0254272fe85f3b070";
-    hash = "sha256-k7CHL59tRjfly1xV+TXjNitkhV7q6qtMhuc+QO5ASkI=";
+    rev = "19fef88dbbb077d99052e06f3cd9a3675e7bf3aa";
+    hash = "sha256-0lQ6LyfjZ1/dc6QjB4a1aBcfxY5lIJJEonwuy9a4V4I=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
