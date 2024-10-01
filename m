From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: remove unecessary tests.version
Date: Tue, 01 Oct 2024 07:45:43 +0000
Message-ID: <345661.patch.d3d339c1e7de@nixpkgs.nixlore.dev>
In-Reply-To: <345661@nixpkgs.nixlore.dev>
References: <345661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345661/commits/d3d339c1e7de5557debf8b611f51a5e3d759298d
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 17ce48993e95..eb5c80011081 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -58,9 +58,6 @@ python3Packages.buildPythonApplication rec {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = harlequin;
-    };
   };
 
   nativeCheckInputs = [
