From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpltoolbox: 25.04.0 -> 25.05.0
Date: Tue, 08 Jul 2025 21:31:37 +0000
Message-ID: <423622.patch.46d4b09b20c9@nixpkgs.nixlore.dev>
In-Reply-To: <423622@nixpkgs.nixlore.dev>
References: <423622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423622/commits/46d4b09b20c9840af87872d2bee5249b4a9c9b2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpltoolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpltoolbox/default.nix b/pkgs/development/python-modules/mpltoolbox/default.nix
index ddada447daf3..991dc38df82b 100644
--- a/pkgs/development/python-modules/mpltoolbox/default.nix
+++ b/pkgs/development/python-modules/mpltoolbox/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "mpltoolbox";
-  version = "25.04.0";
+  version = "25.05.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "mpltoolbox";
     tag = version;
-    hash = "sha256-+LqPTlVbSxuewWuPNUfGdgQjWFxo7s2i3e21WkNNK78=";
+    hash = "sha256-XDfCzkn/Mr0Rca+Ku/mDSneqSfMHS9i/XUP8vVLSKMQ=";
   };
 
   build-system = [
