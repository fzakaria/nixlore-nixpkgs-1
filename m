From: "Hentioe" <meow.i5.br@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2024.9.0 -> 2024.9.2
Date: Thu, 12 Sep 2024 04:30:34 +0000
Message-ID: <341291.patch.893bb6a6fe01@nixpkgs.nixlore.dev>
In-Reply-To: <341291@nixpkgs.nixlore.dev>
References: <341291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341291/commits/893bb6a6fe015669e658df6864744c1f6795212d
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mise/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/mise/default.nix b/pkgs/tools/misc/mise/default.nix
index 473d7a308f23..7c32bb4884e8 100644
--- a/pkgs/tools/misc/mise/default.nix
+++ b/pkgs/tools/misc/mise/default.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2024.9.0";
+  version = "2024.9.2";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-q515JEpws1UnZm1b8zgGxPvudH846XV+Ct4qKN2mNMQ=";
+    hash = "sha256-RAVQBVJTdKyRxTMiD0tWRG2IAGMQYCz26/yQKomrmI8=";
 
     # registry is not needed for compilation nor for tests.
     # contains files with the same name but different case, which cause problems with hash on darwin
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
     '';
   };
 
-  cargoHash = "sha256-jGqaGbue+AEK0YjhHMlm84XBgA20p8Um03TjctjXVz0=";
+  cargoHash = "sha256-1N7rw+uoNoas2hfBKeYjS1qwAG9kPb8OVDHWiwe405M=";
 
   nativeBuildInputs = [ installShellFiles pkg-config ];
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
