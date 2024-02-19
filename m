From: "zaporter" <opensource@zackporter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmongocrypt: 1.7.4 -> 1.8.4
Date: Mon, 19 Feb 2024 22:28:30 +0000
Message-ID: <290048.patch.5debff795c35@nixpkgs.nixlore.dev>
In-Reply-To: <290048@nixpkgs.nixlore.dev>
References: <290048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290048/commits/5debff795c354afc0fee574ce9e228cdd6fdb715
X-GitHub-Login: zaporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmongocrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libmongocrypt/default.nix b/pkgs/development/libraries/libmongocrypt/default.nix
index f45d41fed628..4925acef2ed9 100644
--- a/pkgs/development/libraries/libmongocrypt/default.nix
+++ b/pkgs/development/libraries/libmongocrypt/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libmongocrypt";
-  version = "1.7.4";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = pname;
     rev = version;
-    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
+    hash = "sha256-Ju1RTRyOVzS2+o4yGR40kDmVNbWSAglpq8vxYn6eCBU=";
   };
 
   patches = [
