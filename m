From: "Emily Strunz" <estrunz5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add ejstrunz
Date: Tue, 27 May 2025 22:01:40 +0000
Message-ID: <411545.patch.569ec5457d64@nixpkgs.nixlore.dev>
In-Reply-To: <411545@nixpkgs.nixlore.dev>
References: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545/commits/569ec5457d6414e4a36702fdfb344a0cdc34d512
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/ci/cider-2/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4e700fe1e9e3..9d0adf5ef6ea 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7138,6 +7138,13 @@
     githubId = 7649041;
     name = "Vlad Petrov";
   };
+  ejstrunz = {
+    email = "estrunz5@gmail.com";
+    github = "ejstrunz";
+    githubId = 180565002;
+    name = "Emily Strunz";
+    keys = [ { fingerprint = "4640 B8AD 77E2 86D2 5D4E  2398 252E A85D 6B1D 263E"; } ];
+  };
   eken = {
     email = "edvin.kallstrom@protonmail.com";
     github = "Eken-beep";
diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 3bb4747be8e9..98684bf55bda 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -45,6 +45,7 @@ appimageTools.wrapType2 rec {
     maintainers = with lib.maintainers; [
       itsvic-dev
       l0r3v
+      ejstrunz
     ];
     platforms = [ "x86_64-linux" ];
   };
