From: =?utf-8?q?R=C3=A9mi_Akirazar?= <randormi@devcpu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update vintagestory from 1.19.8 to 1.20.1 & added niraethm as maintainer
Date: Mon, 20 Jan 2025 04:47:30 +0000
Message-ID: <375235.patch.3e1f4c5e6117@nixpkgs.nixlore.dev>
In-Reply-To: <375235@nixpkgs.nixlore.dev>
References: <375235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375235/commits/3e1f4c5e6117156b7f7499e27b3efbad870e6191
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 7 +++++++
 pkgs/by-name/vi/vintagestory/package.nix | 5 +++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b1cbbb11037..70cb8c8006a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16441,6 +16441,13 @@
     github = "nipeharefa";
     githubId = 12620257;
   };
+  niraethm = {
+    name = "Rémi Akirazar";
+    email = "randormi@devcpu.co";
+    matrix = "@lsygonul:bark.lgbt";
+    github = "niraethm";
+    githubId = 20865531;
+  };
   NIS = {
     name = "NSC IT Solutions";
     github = "dev-nis";
diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 361550405f88..a5ab34119d2b 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.19.8";
+  version = "1.20.1";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-R6J+ACYDQpOzJZFBizsQGOexR7lMyeoZqz9TnWxfwyM=";
+    sha256 = "15782e6a367fb0a0db504c24c278c125ca73e6370cd6bad5cea4cb5e7e934b53";
   };
 
   nativeBuildInputs = [
@@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.vintagestory.at/";
     license = licenses.unfree;
     maintainers = with maintainers; [
+      niraethm
       artturin
       gigglesquid
     ];
