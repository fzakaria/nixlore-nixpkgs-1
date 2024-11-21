From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update pkgs/by-name/ur/urh/package.nix
Date: Thu, 21 Nov 2024 16:16:23 +0000
Message-ID: <357930.patch.ada2f60d252c@nixpkgs.nixlore.dev>
In-Reply-To: <357930@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930/commits/ada2f60d252cf9715c1cf7a1482a4cc4ef0e9235
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index a0865070e29a..932c5bd56c1a 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -43,7 +43,7 @@ python3Packages.buildPythonApplication rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
+      name = "urh";
       exec = "urh";
       icon = "urh";
       desktopName = "Universal Radio Hacker";
