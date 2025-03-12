From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sedutil: 1.49.6 -> 1.49.7
Date: Wed, 12 Mar 2025 04:12:03 +0000
Message-ID: <389148.patch.2b86c258d6ce@nixpkgs.nixlore.dev>
In-Reply-To: <389148@nixpkgs.nixlore.dev>
References: <389148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389148/commits/2b86c258d6ce9c67acf04c88d573fa28a5ddb746
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sedutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sedutil/package.nix b/pkgs/by-name/se/sedutil/package.nix
index 794b4c1af612..fab012482eec 100644
--- a/pkgs/by-name/se/sedutil/package.nix
+++ b/pkgs/by-name/se/sedutil/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sedutil";
-  version = "1.49.6";
+  version = "1.49.7";
 
   src = fetchFromGitHub {
     owner = "Drive-Trust-Alliance";
     repo = "sedutil";
     tag = version;
-    hash = "sha256-5Fj5bFjtkaxan2vqQTxxlpcR3FK2HrFS6/9cM2xaZRI=";
+    hash = "sha256-gas2OMy3p8cQHKsniRXYyxKo98dxmHg44AA2KujLN6w=";
   };
 
   postPatch = ''
