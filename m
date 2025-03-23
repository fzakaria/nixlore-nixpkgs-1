From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cleaning
Date: Sun, 23 Mar 2025 17:59:48 +0000
Message-ID: <392467.patch.07496ebf3b5d@nixpkgs.nixlore.dev>
In-Reply-To: <392467@nixpkgs.nixlore.dev>
References: <392467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392467/commits/07496ebf3b5df009e0d56ec475a909949682ef22
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     |  5 +++++
 .../networking/cluster/helm-sops/default.nix        | 13 ++++++-------
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fd6c293a7ad..dc522652c6a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13849,6 +13849,11 @@
     githubId = 839693;
     name = "Ingolf Wanger";
   };
+  mrupnikm = {
+    github = "mrupnikm";
+    githubId = 93078189;
+    name = "Matic Rupnik";
+  };
   msanft = {
     email = "moritz.sanft@outlook.de";
     matrix = "@msanft:matrix.org";
diff --git a/pkgs/applications/networking/cluster/helm-sops/default.nix b/pkgs/applications/networking/cluster/helm-sops/default.nix
index 468f5f0c27a1..f5d2381c2619 100644
--- a/pkgs/applications/networking/cluster/helm-sops/default.nix
+++ b/pkgs/applications/networking/cluster/helm-sops/default.nix
@@ -2,13 +2,12 @@
 
 buildGoModule rec {
   pname = "helm-sops";
-  version = "20250205-1";  # Replace with the correct version
-
+  version = "20250205-1";
   src = fetchFromGitHub {
-    owner = "camptocamp";  # Replace with the correct owner
+    owner = "camptocamp";
     repo = "helm-sops";
     rev = "20250205-1";
-    sha256 = "sha256-xkHv+PM2acwk9uwAHlVgBbJKhofAU60KJykMEx7Zq8I=";  # Replace with the correct sha256 hash
+    sha256 = "sha256-xkHv+PM2acwk9uwAHlVgBbJKhofAU60KJykMEx7Zq8I=";
   };
 
   vendorHash = "sha256-jynNpi9XRaLLW1rbvFTgX5CHDoJxagFpx9nGK0F2H0Y=";
@@ -17,8 +16,8 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "A Helm plugin to encrypt secrets with SOPS";
-    homepage = "https://github.com/camptocamp/helm-sops";  # Replace with the correct homepage URL
-    license = licenses.gpl3Only;  # Replace with the correct license
-    maintainers = with maintainers; [ mrupnikm ];  # Replace with your GitHub username
+    homepage = "https://github.com/camptocamp/helm-sops";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mrupnikm ];
   };
 }
