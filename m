From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monotonic-alignment-search: 0.1.1 -> 0.2.0
Date: Tue, 27 May 2025 21:20:55 +0000
Message-ID: <411539.patch.a836189e8599@nixpkgs.nixlore.dev>
In-Reply-To: <411539@nixpkgs.nixlore.dev>
References: <411539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411539/commits/a836189e85999101866b1a519eb6c7bfceb7a471
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monotonic-alignment-search/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/monotonic-alignment-search/default.nix b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
index 36b675c5e62e..c4ce71b7b250 100644
--- a/pkgs/development/python-modules/monotonic-alignment-search/default.nix
+++ b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "monotonic-alignment-search";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eginhard";
     repo = "monotonic_alignment_search";
     tag = "v${version}";
-    hash = "sha256-qBkJKED0KVArhzmhZo8UuWQ55XMMBgvKM3xOwiPVwKU=";
+    hash = "sha256-N714DfLyrdhhm2yWlMzUVZkQ5Ys2aOmtEcxACGM665Y=";
   };
 
   build-system = [
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/eginhard/monotonic_alignment_search";
     description = "Monotonically align text and speech";
-    changelog = "https://github.com/eginhard/monotonic_alignment_search/releases/tag/v${version}";
+    changelog = "https://github.com/eginhard/monotonic_alignment_search/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jbgi ];
   };
