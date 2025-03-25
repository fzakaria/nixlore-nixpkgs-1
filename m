From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.this-thread: 1.0.2 -> 1.0.3
Date: Tue, 25 Mar 2025 11:49:32 +0000
Message-ID: <393056.patch.df8c6eb9fda0@nixpkgs.nixlore.dev>
In-Reply-To: <393056@nixpkgs.nixlore.dev>
References: <393056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393056/commits/df8c6eb9fda0c46c0eed44bae2ad96c1973c5b72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/this-thread/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/this-thread/default.nix b/pkgs/development/emilua-plugins/this-thread/default.nix
index 97d8126f9de7..cb3e328c464a 100644
--- a/pkgs/development/emilua-plugins/this-thread/default.nix
+++ b/pkgs/development/emilua-plugins/this-thread/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-this-thread";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "this-thread";
     rev = "v${version}";
-    hash = "sha256-K9RQh/OnbQnqltfT9y36N/hEZxzbMP2aOJJ12FhAzHM=";
+    hash = "sha256-3f2nB6KwNka0P7jnvMZF2+ExuTmICj2NswmRWB+YDKo=";
   };
 
   buildInputs = [
