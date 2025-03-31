From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.azure-ai-vision-imageanalysis: 1.0.0b3 -> 35.0.0
Date: Mon, 31 Mar 2025 15:34:08 +0000
Message-ID: <394948.patch.990bb0fdc548@nixpkgs.nixlore.dev>
In-Reply-To: <394948@nixpkgs.nixlore.dev>
References: <394948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394948/commits/990bb0fdc548e73571622cb3592e653f91fd0fba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-ai-vision-imageanalysis/default.nix               | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
index fe71a257941b..f442ed40ca05 100644
--- a/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
+++ b/pkgs/development/python-modules/azure-ai-vision-imageanalysis/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "azure-ai-vision-imageanalysis";
-  version = "1.0.0b3";
+  version = "35.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-sdk-for-python";
-    tag = "azure-ai-vision-imageanalysis_${version}";
-    hash = "sha256-Hkj9mrjCc8Li8z6e1BjpzANRVx6+DjN0MhTLANMT78E=";
+    tag = "azure-mgmt-containerservice_${version}";
+    hash = "sha256-hfRBJusZEqea5B8FVlYqLD916jn06bfP3tjD8K8Wfog=";
   };
 
   sourceRoot = "${src.name}/sdk/vision/azure-ai-vision-imageanalysis";
