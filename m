From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.rtslib-fb: remove meta.mainProgram as it does not exist
Date: Fri, 14 Mar 2025 16:52:12 +0000
Message-ID: <389871.patch.b6ec380f6656@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/b6ec380f6656bfee6f02c4862364fcfe5746508a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtslib-fb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/rtslib-fb/default.nix b/pkgs/development/python-modules/rtslib-fb/default.nix
index e9eba892e89d..ab2f3b9d5553 100644
--- a/pkgs/development/python-modules/rtslib-fb/default.nix
+++ b/pkgs/development/python-modules/rtslib-fb/default.nix
@@ -47,7 +47,6 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python object API for managing the Linux LIO kernel target";
-    mainProgram = "targetctl";
     homepage = "https://github.com/open-iscsi/rtslib-fb";
     changelog = "https://github.com/open-iscsi/rtslib-fb/releases/tag/v${version}";
     license = lib.licenses.asl20;
