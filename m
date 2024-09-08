From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2024-08-31 -> 0.4.0-unstable-2024-09-05
Date: Sun, 08 Sep 2024 17:31:10 +0000
Message-ID: <340560.patch.86b020557bbb@nixpkgs.nixlore.dev>
In-Reply-To: <340560@nixpkgs.nixlore.dev>
References: <340560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340560/commits/86b020557bbbe27e39af10e113e4f2a7edb0a106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 934b96e2ba85..b7ca907e54d0 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -10,13 +10,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chirp";
-  version = "0.4.0-unstable-2024-08-31";
+  version = "0.4.0-unstable-2024-09-05";
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "fddaaa00e3baa3c4e854ab88ab46fd3b4ced3a62";
-    hash = "sha256-KPdv8E0ZaLK49H2Q749UaLYIXdiplIKTrbkD7+KTAYg=";
+    rev = "f9f5afa33388d3b05af75b40195b6a45a19df9a2";
+    hash = "sha256-wpUtSXSmT9SgwKMYeto7jJGK7ZEFQ/t37wWjUMB86YQ=";
   };
   buildInputs = [
     glib
