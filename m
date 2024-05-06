From: "Sebastian Whiting" <43416527+sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] maintainers: add sjdwhiting
Date: Mon, 06 May 2024 14:37:26 +0000
Message-ID: <309573.patch.aa0059e0c6d2@nixpkgs.nixlore.dev>
In-Reply-To: <309573@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573/commits/aa0059e0c6d2aca45abd79cf5ac4960326d8cd8b
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update maintainer-list.nix

* Update package.nix

* Fix missing semmicolons
---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/wa/wazuh/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d627cb4029d..830810565412 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18710,6 +18710,12 @@
     githubId = 848812;
     name = "Stephan Jau";
   };
+  sjdwhiting = {
+    email = "sebastian@sebsec.io";
+    github = "sjdwhiting";
+    githubId = 43416527;
+    name = "Sebastian Whiting";
+  };
   sjfloat = {
     email = "steve+nixpkgs@jonescape.com";
     github = "sjfloat";
diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
index 2ca6cffc2595..34fc678c9f38 100644
--- a/pkgs/by-name/wa/wazuh/package.nix
+++ b/pkgs/by-name/wa/wazuh/package.nix
@@ -244,6 +244,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Wazuh agent for NixOS";
     homepage = "https://wazuh.com";
-    maintainers = with maintainers; [ V3ntus ];
+    maintainers = with maintainers; [ V3ntus sjdwhiting ];
   };
 }
