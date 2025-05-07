From: "tohmais" <callum.wishart@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add name to maintainers
Date: Wed, 07 May 2025 01:47:59 +0000
Message-ID: <404806.patch.584741c5318e@nixpkgs.nixlore.dev>
In-Reply-To: <404806@nixpkgs.nixlore.dev>
References: <404806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404806/commits/584741c5318ec6835e00920db2300bd99ace9593
X-GitHub-Login: tohmais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 5 +++++
 pkgs/data/themes/sddm-tokyo-night/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 53ec3bcfebd4..21af8c3611d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24805,6 +24805,11 @@
     githubId = 74688871;
     name = "Tochukwu Ahanonu";
   };
+  tohmais = {
+    github = "tohmais";
+    githubId = 48165643;
+    name = "tohmais";
+  };
   tomahna = {
     email = "kevin.rauscher@tomahna.fr";
     github = "Tomahna";
diff --git a/pkgs/data/themes/sddm-tokyo-night/default.nix b/pkgs/data/themes/sddm-tokyo-night/default.nix
index c5043664d275..a60e58585781 100644
--- a/pkgs/data/themes/sddm-tokyo-night/default.nix
+++ b/pkgs/data/themes/sddm-tokyo-night/default.nix
@@ -43,5 +43,6 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.lgpl21;
 
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [tohmais];
   };
 }
