From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pdm-build-locked: 0.3.4 -> 0.3.5
Date: Wed, 05 Mar 2025 21:09:11 +0000
Message-ID: <387402.patch.66079e780254@nixpkgs.nixlore.dev>
In-Reply-To: <387402@nixpkgs.nixlore.dev>
References: <387402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387402/commits/66079e7802549f5ebe3c44e81b9d6ca75c687287
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pdm-build-locked/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pdm-build-locked/default.nix b/pkgs/development/python-modules/pdm-build-locked/default.nix
index db6929aa35b5..a497d6f658d6 100644
--- a/pkgs/development/python-modules/pdm-build-locked/default.nix
+++ b/pkgs/development/python-modules/pdm-build-locked/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pdm-build-locked";
-  version = "0.3.4";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm-build-locked";
     tag = version;
-    hash = "sha256-22p9QQZOiDp4IlMK7tn4eSws3lKcThcHvIQpIX/cYrU=";
+    hash = "sha256-TfQYWpeE+rN1GR84W89LFAs6Bs68E9FYQm0b6kPZH2E=";
   };
 
   postPatch = ''
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pdm-build-locked is a pdm plugin to publish locked dependencies as optional-dependencies";
     homepage = "https://github.com/pdm-project/pdm-build-locked";
-    changelog = "https://github.com/pdm-project/pdm-build-locked/releases/tag/${version}";
+    changelog = "https://github.com/pdm-project/pdm-build-locked/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
