From: "Mike Aizatsky" <mike.aizatsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcov 2.1
Date: Sun, 26 May 2024 18:15:20 +0000
Message-ID: <314909.patch.e1879dd66ffe@nixpkgs.nixlore.dev>
In-Reply-To: <314909@nixpkgs.nixlore.dev>
References: <314909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314909/commits/e1879dd66ffe5a564f59d2fad8a9669ea4edbcf3
X-GitHub-Login: mikea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/lcov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/lcov/default.nix b/pkgs/development/tools/analysis/lcov/default.nix
index 349b44730b8a..1ccebd8b4405 100644
--- a/pkgs/development/tools/analysis/lcov/default.nix
+++ b/pkgs/development/tools/analysis/lcov/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lcov";
-  version = "1.16";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "linux-test-project";
     repo = "lcov";
     rev = "v${version}";
-    sha256 = "sha256-X1T5OqR6NgTNGedH1on3+XZ7369007By6tRJK8xtmbk=";
+    sha256 = "";
   };
 
   nativeBuildInputs = [ makeWrapper ];
