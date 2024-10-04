From: "nashamri" <designernasser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kupfer: 321 -> 327
Date: Fri, 04 Oct 2024 14:19:33 +0000
Message-ID: <346440.patch.524db4cbd92c@nixpkgs.nixlore.dev>
In-Reply-To: <346440@nixpkgs.nixlore.dev>
References: <346440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346440/commits/524db4cbd92cde2508a9e8bcbbe645f85e03149e
X-GitHub-Login: nashamri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kupfer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
index c184a78deaf4..2e2da1f9df12 100644
--- a/pkgs/applications/misc/kupfer/default.nix
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -19,13 +19,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "kupfer";
-  version = "321";
+  version = "327";
 
   format = "other";
 
   src = fetchurl {
-    url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.bz2";
-    sha256 = "0nagjp63gxkvsgzrpjk78cbqx9a7rbnjivj1avzb2fkhrlxa90c7";
+    url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";
+    sha256 = "sha256-F5ScSfD/LwpSOAAqTN0WX5yFhoz23DYfeCC+KuvixYM=";
   };
 
   nativeBuildInputs = [
