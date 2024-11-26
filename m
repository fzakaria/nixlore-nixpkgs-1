From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifold: 2.5.1-unstable-2024-11-08 -> 3.0.0
Date: Tue, 26 Nov 2024 06:05:13 +0000
Message-ID: <359194.patch.d738fdbadf01@nixpkgs.nixlore.dev>
In-Reply-To: <359194@nixpkgs.nixlore.dev>
References: <359194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359194/commits/d738fdbadf01e564e29d942f68ad9b07d0d27b4d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0571bf83315df2d8870c0782c433b6d54ee1a6cd)
---
 pkgs/by-name/ma/manifold/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 994cac355cca..4c248a807b4e 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "manifold";
-  version = "2.5.1-unstable-2024-11-08";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "elalish";
     repo = "manifold";
-    rev = "66bca6e3fdfce0f590ca84edc1a6256502636f4b";
-    hash = "sha256-XgmJtkBf5SOgvtwU2x1cJLjEQKEmKnB40oIaoYrUYEQ=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-02bZAPA4mnWzS9NYVcSW0JE7BidrwzNKBO2nl7BxiiE=";
   };
 
   nativeBuildInputs = [ cmake ];
