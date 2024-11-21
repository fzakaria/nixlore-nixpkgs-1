From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghstack: 0.9.3 -> 0.9.4
Date: Thu, 21 Nov 2024 01:43:39 +0000
Message-ID: <357740.patch.de9074338a5a@nixpkgs.nixlore.dev>
In-Reply-To: <357740@nixpkgs.nixlore.dev>
References: <357740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357740/commits/de9074338a5af6476cf7263a21b9cccb78d0edf6
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ezyang/ghstack/compare/0c412bf..fa7e702
---
 pkgs/by-name/gh/ghstack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
index db5fb051a26d..e10fb5106c9f 100644
--- a/pkgs/by-name/gh/ghstack/package.nix
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ghstack";
-  version = "0.9.3";
+  version = "0.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ezyang";
     repo = "ghstack";
-    rev = "0c412bf0d9515e11b58cddaeb1b1d9f0b17a5295";
-    hash = "sha256-VDsYIeFL8U5anUJ9KtWhEUeuoaO2qu5K7lSnGTjxNGs=";
+    rev = "fa7e7023d798aad6b115b88c5ad67ce88a4fc2a6";
+    hash = "sha256-Ywwjeupa8eE/vkrbl5SIbvQs53xaLnq9ieWRFwzmuuc=";
   };
 
   build-system = [ python3.pkgs.poetry-core ];
