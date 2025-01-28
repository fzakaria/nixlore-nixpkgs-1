From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python3Packages.cppyy: rev -> tag
Date: Tue, 28 Jan 2025 10:32:33 +0000
Message-ID: <377524.patch.ab78d4cc675d@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/ab78d4cc675d5f7f48d9c8b5f2327297f3f52ae4
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cppyy/default.nix b/pkgs/development/python-modules/cppyy/default.nix
index 4193b8a76f2b..042c332af956 100644
--- a/pkgs/development/python-modules/cppyy/default.nix
+++ b/pkgs/development/python-modules/cppyy/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "wlav";
     repo = pname;
-    rev = "${pname}-${version}";
+    tag = "${pname}-${version}";
     hash = "sha256-Q40zV7t7iQBJKjqpsvhqcsVtwuYzJkfBRoT1iQxh6rc=";
   };
 
