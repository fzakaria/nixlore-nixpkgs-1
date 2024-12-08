From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emiluaPlugins.this-thread: 1.0.0 -> 1.0.1
Date: Sun, 08 Dec 2024 04:19:05 +0000
Message-ID: <363051.patch.88ed58906d13@nixpkgs.nixlore.dev>
In-Reply-To: <363051@nixpkgs.nixlore.dev>
References: <363051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363051/commits/88ed58906d136216e44450c9d08ed2fcb9b677d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/emilua-plugins/this-thread/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/emilua-plugins/this-thread/default.nix b/pkgs/development/emilua-plugins/this-thread/default.nix
index 1430359d133c..7351ed474a87 100644
--- a/pkgs/development/emilua-plugins/this-thread/default.nix
+++ b/pkgs/development/emilua-plugins/this-thread/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emilua-this-thread";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "this-thread";
     rev = "v${version}";
-    hash = "sha256-JmAe69heZ406LE2aaSxQXJYu/iv1cS90KHecQJYoiKQ=";
+    hash = "sha256-AvvRHy5llxkYt7aRO0KepCX032hhxhOr/c680VBrnBQ=";
   };
 
   buildInputs = [
