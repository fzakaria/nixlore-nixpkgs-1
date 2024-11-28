From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] cargo-audit: reformat with nixfmt-rfc-style
Date: Thu, 28 Nov 2024 06:01:36 +0000
Message-ID: <359737.patch.999124297c43@nixpkgs.nixlore.dev>
In-Reply-To: <359737@nixpkgs.nixlore.dev>
References: <359737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359737/commits/999124297c43f69d6a20113eee24339dd31aabec
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-audit/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-audit/default.nix b/pkgs/development/tools/rust/cargo-audit/default.nix
index 54097ecf27ff..278182395abf 100644
--- a/pkgs/development/tools/rust/cargo-audit/default.nix
+++ b/pkgs/development/tools/rust/cargo-audit/default.nix
@@ -23,11 +23,10 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      openssl
-      zlib
-    ];
+  buildInputs = [
+    openssl
+    zlib
+  ];
 
   buildFeatures = [ "fix" ];
 
