From: "Rolf Heckemann" <git@soundray.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{RNifti,RNiftyReg}: fix build
Date: Sat, 08 Jun 2024 14:58:42 +0000
Message-ID: <318296.patch.3b8d7a4ddb79@nixpkgs.nixlore.dev>
In-Reply-To: <318296@nixpkgs.nixlore.dev>
References: <318296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318296/commits/3b8d7a4ddb79a8eddd238a404383c0f8e8978c63
X-GitHub-Login: soundray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ce5f581be1bc..a89ae7772695 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -742,6 +742,8 @@ let
     vapour = with pkgs; [ proj.dev gdal ];
     MedianaDesigner = [ pkgs.zlib.dev ];
     ChemmineOB = [ pkgs.eigen ];
+    RNifti = [ pkgs.zlib.dev ];
+    RNiftyReg = [ pkgs.zlib.dev ];
   };
 
   packagesRequiringX = [
