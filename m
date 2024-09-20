From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2024-09-05 -> 0.4.0-unstable-2024-09-19
Date: Fri, 20 Sep 2024 10:27:37 +0000
Message-ID: <343231.patch.11b2907140f4@nixpkgs.nixlore.dev>
In-Reply-To: <343231@nixpkgs.nixlore.dev>
References: <343231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343231/commits/11b2907140f49c479a8b197457009ee182ab9302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index b7ca907e54d0..7026312d5caf 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -10,13 +10,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chirp";
-  version = "0.4.0-unstable-2024-09-05";
+  version = "0.4.0-unstable-2024-09-19";
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "f9f5afa33388d3b05af75b40195b6a45a19df9a2";
-    hash = "sha256-wpUtSXSmT9SgwKMYeto7jJGK7ZEFQ/t37wWjUMB86YQ=";
+    rev = "786e37ce269a4bf50bd7a75143479862f52c0eeb";
+    hash = "sha256-+vY4d4z5oqrhPqokSGwCCP/oNz0al3+91akisSESXGk=";
   };
   buildInputs = [
     glib
