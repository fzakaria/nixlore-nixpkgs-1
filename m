From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mytetra: 1.44.55 -> 1.44.183
Date: Thu, 13 Mar 2025 07:42:11 +0000
Message-ID: <389442.patch.f0a467ec8b97@nixpkgs.nixlore.dev>
In-Reply-To: <389442@nixpkgs.nixlore.dev>
References: <389442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389442/commits/f0a467ec8b970130739f4e13c2d49bd55d77c5c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mytetra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/mytetra/default.nix b/pkgs/applications/office/mytetra/default.nix
index 53e3fcad15c8..ee4fdc7e9c41 100644
--- a/pkgs/applications/office/mytetra/default.nix
+++ b/pkgs/applications/office/mytetra/default.nix
@@ -10,13 +10,13 @@
 
 mkDerivation rec {
   pname = "mytetra";
-  version = "1.44.55";
+  version = "1.44.183";
 
   src = fetchFromGitHub {
     owner = "xintrea";
     repo = "mytetra_dev";
     rev = "v.${version}";
-    sha256 = "sha256-jQXnDoLkqbDZxfsYKPDsTOE7p/BFeA8wEznpbkRVGdw=";
+    sha256 = "sha256-9fPioIws+9rzczCsbtOS/ra4eW5FZZeiKmDpqJqx3MQ=";
   };
 
   nativeBuildInputs = [
