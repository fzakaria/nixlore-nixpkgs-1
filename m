From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: 0-unstable-2025-02-02 -> 0-unstable-2025-02-07
Date: Wed, 19 Feb 2025 23:11:58 +0000
Message-ID: <383500.patch.c18d69b0afd5@nixpkgs.nixlore.dev>
In-Reply-To: <383500@nixpkgs.nixlore.dev>
References: <383500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383500/commits/c18d69b0afd572d0b198a83491adce81344b5390
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urn-timer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urn-timer/package.nix b/pkgs/by-name/ur/urn-timer/package.nix
index be1200432b10..53f4526ce2e7 100644
--- a/pkgs/by-name/ur/urn-timer/package.nix
+++ b/pkgs/by-name/ur/urn-timer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "0-unstable-2025-02-02";
+  version = "0-unstable-2025-02-07";
 
   src = fetchFromGitHub {
     owner = "paoloose";
     repo = "urn";
-    rev = "124b411301f20d62b69832bbe1f7e6af2df85e9f";
-    hash = "sha256-7mSuu2eebKWlMPOQAHBTYRxEEkpygrfKK7C1Ts8py6U=";
+    rev = "0486ff9af0a404e73d66ea3d8ad7f9107efff35f";
+    hash = "sha256-3fgKs0cWr972pYLTfIy6HLDP+GUdNog4FEQ70ACKYKI=";
   };
 
   nativeBuildInputs = [
