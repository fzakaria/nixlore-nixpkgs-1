From: "sigkill" <blakat360@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make pdm build on mac by adding the python package 'first' as a build input
Date: Mon, 20 Nov 2023 10:57:27 +0000
Message-ID: <268692.patch.5ea24e7058d5@nixpkgs.nixlore.dev>
In-Reply-To: <268692@nixpkgs.nixlore.dev>
References: <268692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268692/commits/5ea24e7058d5cbeb409cfacba5e6d6688e8e0ee7
X-GitHub-Login: ed-aka-yaboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/pdm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
index aabdf1724411..5994e39c9555 100644
--- a/pkgs/tools/package-management/pdm/default.nix
+++ b/pkgs/tools/package-management/pdm/default.nix
@@ -57,9 +57,10 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [
     blinker
-    certifi
     cachecontrol
+    certifi
     findpython
+    first
     installer
     packaging
     platformdirs
