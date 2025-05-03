From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.livekit-protocol: 1.0.2 -> 1.0.7
Date: Sat, 03 May 2025 11:57:55 +0000
Message-ID: <403901.patch.b414d6275ac6@nixpkgs.nixlore.dev>
In-Reply-To: <403901@nixpkgs.nixlore.dev>
References: <403901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403901/commits/b414d6275ac69edd729e4d55df10fc1b5a04a90a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/livekit-protocol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index 14aa92d3e9d0..443551e1634f 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "livekit-protocol";
-  version = "1.0.2";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "python-sdks";
-    tag = "protocol-v${version}";
-    hash = "sha256-1La7XYTo9onQFNx84CwabPM6N6LXIn/7swH50hFQvB8=";
+    tag = "rtc-v${version}";
+    hash = "sha256-sPcPLVEhQCSd0jxTBwUOiS4EUrOKOfDfV31ZwA4iStI=";
   };
 
   pypaBuildFlags = [ "livekit-protocol" ];
