From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuptime: 5.2.6 -> 5.2.7
Date: Sat, 12 Dec 2026 18:53:04 +0000
Message-ID: <601470.patch.d0f89bd445f0@nixpkgs.nixlore.dev>
In-Reply-To: <601470@nixpkgs.nixlore.dev>
References: <601470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601470/commits/d0f89bd445f0a84b9645694f856b52b453f670c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuptime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuptime/package.nix b/pkgs/by-name/tu/tuptime/package.nix
index 1e5d02d221b1..fb5108d32309 100644
--- a/pkgs/by-name/tu/tuptime/package.nix
+++ b/pkgs/by-name/tu/tuptime/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuptime";
-  version = "5.2.6";
+  version = "5.2.7";
 
   src = fetchFromGitHub {
     owner = "rfmoz";
     repo = "tuptime";
     rev = finalAttrs.version;
-    sha256 = "sha256-ESdhp65OclwhbqXjC5bA+qTx22H5haINZPg7G1PXnaI=";
+    sha256 = "sha256-sXBqVR6DHdmu3i8EpEDnKPBMAZyrcxvDZjNpE0MHKDk=";
   };
 
   nativeBuildInputs = [
