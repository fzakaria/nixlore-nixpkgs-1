From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] watson: update homepage
Date: Tue, 25 Mar 2025 10:30:10 +0000
Message-ID: <393043.patch.7a4f8e976a5f@nixpkgs.nixlore.dev>
In-Reply-To: <393043@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043/commits/7a4f8e976a5f49ce8dec54a074ee89a4d81cf686
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watson/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix
index 93c5974e7bdf..38ee0e27b87c 100644
--- a/pkgs/by-name/wa/watson/package.nix
+++ b/pkgs/by-name/wa/watson/package.nix
@@ -13,17 +13,17 @@ buildPythonApplication rec {
   version = "2.1.0";
 
   src = fetchFromGitHub {
-    owner = "TailorDev";
+    owner = "jazzband";
     repo = "Watson";
     rev = version;
     sha256 = "sha256-/AASYeMkt18KPJljAjNPRYOpg/T5xuM10LJq4LrFD0g=";
   };
 
   patches = [
-    # https://github.com/TailorDev/Watson/pull/473
+    # https://github.com/jazzband/Watson/pull/473
     (fetchpatch {
       name = "fix-completion.patch";
-      url = "https://github.com/TailorDev/Watson/commit/43ad061a981eb401c161266f497e34df891a5038.patch";
+      url = "https://github.com/jazzband/Watson/commit/43ad061a981eb401c161266f497e34df891a5038.patch";
       sha256 = "sha256-v8/asP1wooHKjyy9XXB4Rtf6x+qmGDHpRoHEne/ZCxc=";
     })
   ];
@@ -49,7 +49,7 @@ buildPythonApplication rec {
   nativeBuildInputs = [ installShellFiles ];
 
   meta = with lib; {
-    homepage = "https://tailordev.github.io/Watson/";
+    homepage = "https://github.com/jazzband/Watson";
     description = "Wonderful CLI to track your time!";
     mainProgram = "watson";
     license = licenses.mit;
