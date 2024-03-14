From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.skytemple-files: Fetch submodules for ASM patches
Date: Thu, 14 Mar 2024 17:33:38 +0000
Message-ID: <295942.patch.1ab2cc8f8461@nixpkgs.nixlore.dev>
In-Reply-To: <295942@nixpkgs.nixlore.dev>
References: <295942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295942/commits/1ab2cc8f84614221148e0ff7c59d9be93994c2d9
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skytemple-files/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
index 5e60c73de699..ddbdc1db0342 100644
--- a/pkgs/development/python-modules/skytemple-files/default.nix
+++ b/pkgs/development/python-modules/skytemple-files/default.nix
@@ -37,7 +37,9 @@ buildPythonPackage rec {
     owner = "SkyTemple";
     repo = pname;
     rev = version;
-    hash = "sha256-OkokbVD8j+Sgypj25demzSZdiAEf8TJrnl0QRIM2HsI=";
+    hash = "sha256-Len1Cz5NLAg7siabrKxRVxeybwASVi6RhR+P9U9HNlU=";
+    # Most patches are in submodules
+    fetchSubmodules = true;
   };
 
   postPatch = ''
