From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyephember2: 0.4.12 -> 2
Date: Mon, 12 May 2025 01:11:41 +0000
Message-ID: <406314.patch.792696926d2d@nixpkgs.nixlore.dev>
In-Reply-To: <406314@nixpkgs.nixlore.dev>
References: <406314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406314/commits/792696926d2d13008f2608c68abe50a7729448ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyephember2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyephember2/default.nix b/pkgs/development/python-modules/pyephember2/default.nix
index 35af2f5e8da1..fd4ee04d2abd 100644
--- a/pkgs/development/python-modules/pyephember2/default.nix
+++ b/pkgs/development/python-modules/pyephember2/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyephember2";
-  version = "0.4.12";
+  version = "2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "roberty99";
     repo = "pyephember2";
-    tag = version;
-    hash = "sha256-R63Ts+1620QQOFF8o2/6CFNZi5jAeWTQkElgqZhNA7c=";
+    tag = "Release${version}";
+    hash = "sha256-BxDXjrXPx6UNWo7mGLzbIGtenE0B10x39iCUCzGFAr0=";
   };
 
   build-system = [ setuptools ];
