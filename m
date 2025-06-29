From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guidance: 0.2.1 -> 0.2.4
Date: Sun, 29 Jun 2025 21:05:37 +0000
Message-ID: <421117.patch.5606ccae434d@nixpkgs.nixlore.dev>
In-Reply-To: <421117@nixpkgs.nixlore.dev>
References: <421117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421117/commits/5606ccae434d3a6db78cf2d2c6f3e40cd09c3d11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guidance/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/guidance/default.nix b/pkgs/development/python-modules/guidance/default.nix
index c08c56a68533..fb1d61c508f6 100644
--- a/pkgs/development/python-modules/guidance/default.nix
+++ b/pkgs/development/python-modules/guidance/default.nix
@@ -36,14 +36,14 @@
 
 buildPythonPackage rec {
   pname = "guidance";
-  version = "0.2.1";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "guidance-ai";
     repo = "guidance";
     tag = version;
-    hash = "sha256-FBnND9kCIVmE/IEz3TNOww8x0EAH6TTBYfKTprqSbDg=";
+    hash = "sha256-pjNQuiWJTt76jke8elSkOFydEwzRhq7xyTlSNXE/eLY=";
   };
 
   build-system = [
@@ -118,7 +118,7 @@ buildPythonPackage rec {
   meta = {
     description = "Guidance language for controlling large language models";
     homepage = "https://github.com/guidance-ai/guidance";
-    changelog = "https://github.com/guidance-ai/guidance/releases/tag/v${version}";
+    changelog = "https://github.com/guidance-ai/guidance/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
   };
