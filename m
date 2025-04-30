From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.testresources: 2.0.1 -> 2.0.2
Date: Wed, 30 Apr 2025 16:08:33 +0000
Message-ID: <403099.patch.c1bbb1d3b183@nixpkgs.nixlore.dev>
In-Reply-To: <403099@nixpkgs.nixlore.dev>
References: <403099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403099/commits/c1bbb1d3b18338bd5c8050af937f005bc50e22d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testresources/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
index 7d4710c74388..d7a22ca5b5e3 100644
--- a/pkgs/development/python-modules/testresources/default.nix
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "testresources";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ee9d1982154a1e212d4e4bac6b610800bfb558e4fb853572a827bc14a96e4417";
+    sha256 = "sha256-LL89fgCrLp/iS3VKECZE9vM0JEmARkw4IzsYEn8d6uw=";
   };
 
   postPatch = ''
