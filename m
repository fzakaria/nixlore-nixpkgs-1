From: "Max Guppy" <theonly@mrcat.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fprintd: 1.94.4 -> 1.94.5
Date: Mon, 10 Mar 2025 08:58:36 +0000
Message-ID: <388631.patch.0972a26aa1ef@nixpkgs.nixlore.dev>
In-Reply-To: <388631@nixpkgs.nixlore.dev>
References: <388631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388631/commits/0972a26aa1ef796fcd262a7b2de069cd95c623ca
X-GitHub-Login: TheOnlyMrCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fprintd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fprintd/package.nix b/pkgs/by-name/fp/fprintd/package.nix
index aeddeebba167..18214fb2cc89 100644
--- a/pkgs/by-name/fp/fprintd/package.nix
+++ b/pkgs/by-name/fp/fprintd/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fprintd";
-  version = "1.94.4";
+  version = "1.94.5";
   outputs = [
     "out"
     "devdoc"
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libfprint";
     repo = "fprintd";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-B2g2d29jSER30OUqCkdk3+Hv5T3DA4SUKoyiqHb8FeU=";
+    hash = "sha256-aGIz50S0zfE3rV6QJp8iQz3uUVn8WAL68KU70j8GyOU=";
   };
 
   nativeBuildInputs = [
