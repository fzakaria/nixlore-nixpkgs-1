From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.cppyy-backend: rev -> tag
Date: Tue, 28 Jan 2025 10:32:35 +0000
Message-ID: <377524.patch.6d2f91be588f@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/6d2f91be588fd2f1bc416a5828b328a670050bce
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy-backend/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cppyy-backend/default.nix b/pkgs/development/python-modules/cppyy-backend/default.nix
index e751f61e7844..db98c787d892 100644
--- a/pkgs/development/python-modules/cppyy-backend/default.nix
+++ b/pkgs/development/python-modules/cppyy-backend/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wlav";
     repo = "cppyy-backend";
-    rev = "clingwrapper-${version}";
+    tag = "clingwrapper-${version}";
     hash = "sha256-XTocvkAT5fKH49BnNjnv6ASWU7YGlotKqRMRZrN5HhA=";
   };
 
