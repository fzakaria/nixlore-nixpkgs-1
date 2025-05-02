From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanagawa-icon-theme: 0-unstable-2023-07-03 -> 0-unstable-2025-04-24
Date: Fri, 02 May 2025 06:09:15 +0000
Message-ID: <403550.patch.04a49914bf10@nixpkgs.nixlore.dev>
In-Reply-To: <403550@nixpkgs.nixlore.dev>
References: <403550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403550/commits/04a49914bf10613ef506bca62826d08a50534748
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanagawa-icon-theme/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanagawa-icon-theme/package.nix b/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
index 42573489d134..0fba97e078b8 100644
--- a/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
+++ b/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "kanagawa-icon-theme";
-  version = "0-unstable-2023-07-03";
+  version = "0-unstable-2025-04-24";
 
   src = fetchFromGitHub {
     owner = "Fausto-Korpsvart";
     repo = "Kanagawa-GKT-Theme";
-    rev = "35936a1e3bbd329339991b29725fc1f67f192c1e";
-    hash = "sha256-BZRmjVas8q6zsYbXFk4bCk5Ec/3liy9PQ8fqFGHAXe0=";
+    rev = "825ac8d90e16ce612b487f29ee6db60b5dc63012";
+    hash = "sha256-YOA3qBtMcz0to2yOStd33rF4NGhZWiLAJMo7MHx9nqM=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +43,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ iynaix ];
-    platforms = gtk3.meta.platforms;
+    platforms = platforms.linux;
   };
 }
