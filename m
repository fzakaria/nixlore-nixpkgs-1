From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-oslogin: drop myself from maintainers
Date: Thu, 12 Dec 2024 12:22:32 +0000
Message-ID: <364577.patch.464e04903a06@nixpkgs.nixlore.dev>
In-Reply-To: <364577@nixpkgs.nixlore.dev>
References: <364577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364577/commits/464e04903a0620d0cb8dd4a1db70a0f6a3ba59d8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been using GCP for a while.
---
 nixos/tests/google-oslogin/default.nix           | 2 +-
 pkgs/by-name/go/google-guest-oslogin/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/google-oslogin/default.nix b/nixos/tests/google-oslogin/default.nix
index ace33802289a..e309f0245b50 100644
--- a/nixos/tests/google-oslogin/default.nix
+++ b/nixos/tests/google-oslogin/default.nix
@@ -16,7 +16,7 @@ import ../make-test-python.nix (
   {
     name = "google-oslogin";
     meta = with pkgs.lib.maintainers; {
-      maintainers = [ flokli ];
+      maintainers = [ ];
     };
 
     nodes = {
diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
index 7600952a45b6..84b66892f7ac 100644
--- a/pkgs/by-name/go/google-guest-oslogin/package.nix
+++ b/pkgs/by-name/go/google-guest-oslogin/package.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     description = "OS Login Guest Environment for Google Compute Engine";
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ flokli ];
+    maintainers = with maintainers; [ ];
   };
 }
