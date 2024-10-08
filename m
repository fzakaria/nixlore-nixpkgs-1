From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.auroranoaa: 0.0.3 -> 0.0.5
Date: Tue, 08 Oct 2024 23:59:10 +0000
Message-ID: <347366.patch.86b2794824b6@nixpkgs.nixlore.dev>
In-Reply-To: <347366@nixpkgs.nixlore.dev>
References: <347366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347366/commits/86b2794824b636d1bc87d0fa6a98ce6629fd1f85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auroranoaa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/auroranoaa/default.nix b/pkgs/development/python-modules/auroranoaa/default.nix
index 82820fc05f33..b76ca9fef475 100644
--- a/pkgs/development/python-modules/auroranoaa/default.nix
+++ b/pkgs/development/python-modules/auroranoaa/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonPackage rec {
   pname = "auroranoaa";
-  version = "0.0.3";
+  version = "0.0.5";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "djtimca";
     repo = "aurora-api";
-    rev = version;
-    hash = "sha256-ho0O5aEHCKaTuWh2eW2kY5a7dVGIGBLm4nKxAMq0bZ4=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-bQDFSbYFsGtvPuJNMykynOpBTIeloUoCVRtIuHXR4n0=";
   };
 
   propagatedBuildInputs = [ aiohttp ];
