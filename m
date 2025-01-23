From: "Jinser Kafka" <aimer@purejs.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-hoot: 0.5.0 -> 0.6.0
Date: Thu, 23 Jan 2025 04:37:36 +0000
Message-ID: <376006.patch.0e1121c174de@nixpkgs.nixlore.dev>
In-Reply-To: <376006@nixpkgs.nixlore.dev>
References: <376006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376006/commits/0e1121c174de6f74c8b378210eb0b817f907e4db
X-GitHub-Login: jetjinser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hoot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hoot/package.nix b/pkgs/by-name/gu/guile-hoot/package.nix
index 42f8f06a7b18..76213c206727 100644
--- a/pkgs/by-name/gu/guile-hoot/package.nix
+++ b/pkgs/by-name/gu/guile-hoot/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "guile-hoot";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitLab {
     owner = "spritely";
     repo = "guile-hoot";
     rev = "v${version}";
-    hash = "sha256-n8u0xK2qDLGySxiYWH882/tkL8ggu3hivHn3qdDO9eI=";
+    hash = "sha256-xPU4uLyh3gd2ubyGednCqB3uzKrabhXQhs6vBc8z0ps=";
   };
 
   nativeBuildInputs = [
