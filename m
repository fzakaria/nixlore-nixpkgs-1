From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {,red}baron: fix meta.homepage
Date: Mon, 17 Mar 2025 21:57:36 +0000
Message-ID: <390781.patch.e5c41b56ffef@nixpkgs.nixlore.dev>
In-Reply-To: <390781@nixpkgs.nixlore.dev>
References: <390781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390781/commits/e5c41b56ffef1eeba8af27d0fb5a8c5ce43276e9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/baron/default.nix    | 2 +-
 pkgs/development/python-modules/redbaron/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/baron/default.nix b/pkgs/development/python-modules/baron/default.nix
index 8e766dc78486..d3ef9ed6143e 100644
--- a/pkgs/development/python-modules/baron/default.nix
+++ b/pkgs/development/python-modules/baron/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   doCheck = isPy3k;
 
   meta = with lib; {
-    homepage = "https://github.com/gristlabs/asttokens";
+    homepage = "https://github.com/PyCQA/baron";
     description = "Abstraction on top of baron, a FST for python to make writing refactoring code a realistic task";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ marius851000 ];
diff --git a/pkgs/development/python-modules/redbaron/default.nix b/pkgs/development/python-modules/redbaron/default.nix
index 5938221f7c0d..51efa7937e29 100644
--- a/pkgs/development/python-modules/redbaron/default.nix
+++ b/pkgs/development/python-modules/redbaron/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
-    homepage = "https://github.com/gristlabs/asttokens";
+    homepage = "https://github.com/PyCQA/redbaron";
     description = "Abstraction on top of baron, a FST for python to make writing refactoring code a realistic task";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ marius851000 ];
