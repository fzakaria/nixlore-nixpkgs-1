From: "Kirill Kazakov" <me@kirikaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed trailing whitespaces
Date: Sat, 02 Dec 2023 20:38:57 +0000
Message-ID: <271749.patch.bae005882a16@nixpkgs.nixlore.dev>
In-Reply-To: <271749@nixpkgs.nixlore.dev>
References: <271749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271749/commits/bae005882a166fb306a5a4a5c2f6bebe69cdebb0
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 8e9b47698ce3..b749592229d4 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -94,10 +94,10 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # AttributeError: type object 'Activity' has no attribute 'RUN'
-    # https://github.com/NixOS/nixpkgs/issues/271610 
+    # https://github.com/NixOS/nixpkgs/issues/271610
     "test/widget/test_strava.py"
   ];
-  
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
