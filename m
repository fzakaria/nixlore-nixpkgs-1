From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] python3Packages.cppyy-cling: rev -> tag
Date: Tue, 28 Jan 2025 10:32:34 +0000
Message-ID: <377524.patch.50a593eebe88@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/50a593eebe884243d8ddc06ce7d841ce564fb706
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy-cling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
index 8871b72b925c..539953d938c7 100644
--- a/pkgs/development/python-modules/cppyy-cling/default.nix
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
       clingwrapper = fetchFromGitHub {
         owner = "wlav";
         repo = "cppyy-backend";
-        rev = "cppyy-cling-${version}";
+        tag = "cppyy-cling-${version}";
         hash = "sha256-XTocvkAT5fKH49BnNjnv6ASWU7YGlotKqRMRZrN5HhA=";
       };
       cern-root = fetchurl {
