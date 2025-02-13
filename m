From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python312Packages.sshfs: 2024.9.0 -> 2025.2.0
Date: Thu, 13 Feb 2025 22:06:31 +0000
Message-ID: <381874.patch.44c96ea66f60@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/44c96ea66f60f8cff053b6b4fabebae48c18d0fc
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index 6e056ad9b569..c9724a63a82f 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "sshfs";
-  version = "2024.9.0";
+  version = "2025.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsspec";
     repo = "sshfs";
     tag = version;
-    hash = "sha256-rRcXimthyFLBqt0nMEv7bisL+JNLLZuRH7BopSLM7QQ=";
+    hash = "sha256-O9Va3dLfTko9AfyK4iJa8U6xrtJsNNEeBn9UeRAgmVc=";
   };
 
   build-system = [
@@ -69,7 +69,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "SSH/SFTP implementation for fsspec";
     homepage = "https://github.com/fsspec/sshfs/";
-    changelog = "https://github.com/fsspec/sshfs/releases/tag/${version}";
+    changelog = "https://github.com/fsspec/sshfs/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ melling ];
   };
