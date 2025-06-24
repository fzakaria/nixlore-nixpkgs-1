From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] citrix_workspace: update homepages
Date: Tue, 24 Jun 2025 18:32:34 +0000
Message-ID: <419646.patch.1386a8ff9490@nixpkgs.nixlore.dev>
In-Reply-To: <419646@nixpkgs.nixlore.dev>
References: <419646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419646/commits/1386a8ff9490f1ef3646f83d6e1d3015044a5c8b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/sources.nix       | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
index ff7117e9e7ff..6bcf1307deda 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
@@ -59,7 +59,7 @@ let
       x86hash = "";
       x64suffix = "76";
       x86suffix = "";
-      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest1.html";
     };
 
     "24.08.0" = {
@@ -70,7 +70,7 @@ let
       x86hash = "";
       x64suffix = "98";
       x86suffix = "";
-      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest-2408.html";
     };
 
     "24.11.0" = {
@@ -81,8 +81,9 @@ let
       x86hash = "";
       x64suffix = "85";
       x86suffix = "";
-      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest13.html";
     };
+
     "25.03.0" = {
       major = "25";
       minor = "03";
@@ -91,7 +92,7 @@ let
       x86hash = "";
       x64suffix = "66";
       x86suffix = "";
-      homepage = "https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html";
+      homepage = "https://www.citrix.com/downloads/workspace-app/legacy-workspace-app-for-linux/workspace-app-for-linux-latest-2503.html";
     };
 
   };
