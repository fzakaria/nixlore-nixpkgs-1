From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-02-05 -> 0.4.0-unstable-2025-02-20
Date: Fri, 21 Feb 2025 14:27:01 +0000
Message-ID: <383955.patch.de19bda2ee87@nixpkgs.nixlore.dev>
In-Reply-To: <383955@nixpkgs.nixlore.dev>
References: <383955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383955/commits/de19bda2ee87127c3fe06210eb23019870f5aa52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 9852c7bb525d..ff0312b6d80e 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-02-05";
+  version = "0.4.0-unstable-2025-02-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "3082a03e3eb41a77a4763c75bc6f87dec3209555";
-    hash = "sha256-/aOmed/1Po+RIjDHubZwtPTWJbxP6IU6IVOwOPDdthU=";
+    rev = "0d84388e6c7399d4468016483dd5eb846dece8b0";
+    hash = "sha256-RyIf1yaV08aLPsukQ5Ntsc5vPsZu5Iwo1oYhL+Kqevs=";
   };
 
   nativeBuildInputs = [
