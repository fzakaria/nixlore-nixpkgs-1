From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] sumorobot-manager: use python instead of python3
Date: Thu, 03 Apr 2025 15:25:15 +0000
Message-ID: <395785.patch.9ce28dc726de@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/9ce28dc726de193292550b1eedf4a763f568724b
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/sumorobot-manager/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/sumorobot-manager/default.nix b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
index 32f442fc688a..226d83b6beda 100644
--- a/pkgs/applications/science/robotics/sumorobot-manager/default.nix
+++ b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python3,
+  python,
   qt5,
   fetchFromGitHub,
   wrapPython,
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "07snhwmqqp52vdgr66vx50zxx0nmpmns5cdjgh50hzlhji2z1fl9";
   };
 
-  buildInputs = [ python3 ];
+  buildInputs = [ python ];
   pythonPath = [
     pyqt5.dev
     pyserial
