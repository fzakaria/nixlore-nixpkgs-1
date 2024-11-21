From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update pkgs/by-name/ur/urh/package.nix
Date: Thu, 21 Nov 2024 16:16:24 +0000
Message-ID: <357930.patch.197ea76f8803@nixpkgs.nixlore.dev>
In-Reply-To: <357930@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930/commits/197ea76f8803dd44b27120b0877c1b0db9b82847
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 932c5bd56c1a..a4e824e6e3ad 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -35,10 +35,6 @@ python3Packages.buildPythonApplication rec {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  postFixup = ''
-    wrapQtApp $out/bin/urh
-  '';
-
   doCheck = false;
 
   desktopItems = [
