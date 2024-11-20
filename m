From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-c: 0.14.0 -> 0.15.0
Date: Wed, 20 Nov 2024 19:48:43 +0000
Message-ID: <357641.patch.063a83a71b09@nixpkgs.nixlore.dev>
In-Reply-To: <357641@nixpkgs.nixlore.dev>
References: <357641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357641/commits/063a83a71b09191e9a6ff13dd0d2df1e76c3d8f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbitmq-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rabbitmq-c/package.nix b/pkgs/by-name/ra/rabbitmq-c/package.nix
index 66c70fcf4dd0..39f4434999aa 100644
--- a/pkgs/by-name/ra/rabbitmq-c/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-c/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rabbitmq-c";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "alanxz";
     repo = "rabbitmq-c";
     rev = "v${version}";
-    hash = "sha256-ffdnLEgUg+4G12JntjFag3ZXMvEL42hsrY6VT58ccJ0=";
+    hash = "sha256-uOI+YV9aV/LGlSxr75sSii5jQ005smCVe14QAGNpKY8=";
   };
 
   nativeBuildInputs = [ cmake ];
