From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nco: 5.2.9 -> 5.3.0
Date: Tue, 24 Dec 2024 04:38:28 +0000
Message-ID: <367797.patch.5730da7f4c72@nixpkgs.nixlore.dev>
In-Reply-To: <367797@nixpkgs.nixlore.dev>
References: <367797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367797/commits/5730da7f4c72dae807fe71ced8e512d89858fa52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/nco/package.nix b/pkgs/by-name/nc/nco/package.nix
index ab8a316c4e14..4892b28c3e35 100644
--- a/pkgs/by-name/nc/nco/package.nix
+++ b/pkgs/by-name/nc/nco/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nco";
-  version = "5.2.9";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner = "nco";
     repo = "nco";
     rev = finalAttrs.version;
-    hash = "sha256-EEBtHbaPS6LmtZL2xJPVvQmLsJaxMbxcOeFePRPxCws=";
+    hash = "sha256-ACXz+Rd80qejtKqjJMs35l6HwojnFEDtLMinH4DmnTg=";
   };
 
   nativeBuildInputs = [
