From: "Jon Gjengset" <jon.gjengset@helsing.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixfmt with rfc style
Date: Mon, 19 Aug 2024 13:32:59 +0000
Message-ID: <335815.patch.2aaf216245ec@nixpkgs.nixlore.dev>
In-Reply-To: <335815@nixpkgs.nixlore.dev>
References: <335815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335815/commits/2aaf216245ec8b776e8df9931632bd2be74d3bb6
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 5d432caffa24..11096a193958 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -46,7 +46,10 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
-  outputs = [ "out" "demos" ] ++ lib.optionals pythonSupport [ "dist" ];
+  outputs = [
+    "out"
+    "demos"
+  ] ++ lib.optionals pythonSupport [ "dist" ];
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
