From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicorn-angr: 2.0.1.post1 -> 2.1.4
Date: Tue, 11 Mar 2025 04:26:54 +0000
Message-ID: <388884.patch.29934ca5e540@nixpkgs.nixlore.dev>
In-Reply-To: <388884@nixpkgs.nixlore.dev>
References: <388884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388884/commits/29934ca5e5401874fd6f969b828f670e7a909682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicorn-angr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unicorn-angr/package.nix b/pkgs/by-name/un/unicorn-angr/package.nix
index d85ac29a12d2..1d2241ab9be0 100644
--- a/pkgs/by-name/un/unicorn-angr/package.nix
+++ b/pkgs/by-name/un/unicorn-angr/package.nix
@@ -9,13 +9,13 @@
 stdenv.mkDerivation rec {
   pname = "unicorn-angr";
   # Version must follow what angr requires
-  version = "2.0.1.post1";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "unicorn-engine";
     repo = "unicorn";
     tag = version;
-    hash = "sha256-Jz5C35rwnDz0CXcfcvWjkwScGNQO1uijF7JrtZhM7mI=";
+    hash = "sha256-jEQXjYlLUdKrKPL4XfSbixn2KWJlNG7IYQveF4jDgl4=";
   };
 
   nativeBuildInputs = [
