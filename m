From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-chain: 0-unstable-2024-08-09 -> 0-unstable-2024-11-16
Date: Tue, 10 Dec 2024 08:09:10 +0000
Message-ID: <363846.patch.e7ce8cf7eb61@nixpkgs.nixlore.dev>
In-Reply-To: <363846@nixpkgs.nixlore.dev>
References: <363846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363846/commits/e7ce8cf7eb61ba89a8d2f08c229afc5baab72b47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 1b66e4eb5d21..4916ef8eacbf 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "git-chain";
-  version = "0-unstable-2024-08-09";
+  version = "0-unstable-2024-11-16";
 
   src = fetchFromGitHub {
     owner = "dashed";
     repo = "git-chain";
-    rev = "4fee033ea1ee51bbb6b7f75411f0f4f799aea1e2";
-    hash = "sha256-wQZXixg7mCBUo18z/WCkTWW3R0j2jxs8t1yaQzY3Eu4=";
+    rev = "90165393a9e78b1e0837b8ad0c6acd8b1253731a";
+    hash = "sha256-hRBymc4wmmniD4IwmgxSw1EIkT6omoqdrnwr+Eaa/yg=";
   };
 
-  cargoHash = "sha256-pRxOrlDgfSpUBY2WKfoIH9ngLzb2noiLqxA3/6s+mRw=";
+  cargoHash = "sha256-nx7HRQd9HD9OcK41XiaC4m52atTWTPeGFVX7df2wv+0=";
 
   nativeBuildInputs = [ pkg-config ];
 
