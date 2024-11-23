From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manifold: 2.5.1-unstable-2024-09-15 -> 2.5.1-unstable-2024-11-08
Date: Sat, 23 Nov 2024 10:20:16 +0000
Message-ID: <358374.patch.6f93deba13c7@nixpkgs.nixlore.dev>
In-Reply-To: <358374@nixpkgs.nixlore.dev>
References: <358374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358374/commits/6f93deba13c7da8f4125b6e1f40d8747d60b5c48
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f7a410926c2cfa7af57bd8c3fbcc60d1183ea7b)
---
 pkgs/by-name/ma/manifold/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 6eafc1e001af..994cac355cca 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "manifold";
-  version = "2.5.1-unstable-2024-09-15";
+  version = "2.5.1-unstable-2024-11-08";
 
   src = fetchFromGitHub {
     owner = "elalish";
     repo = "manifold";
-    rev = "22c66051dfdbcefa2012e30dd12c9b5a20f89a01";
-    hash = "sha256-Fbev5dTgXjXdC7fzWfHnypTBel++DiMns8OzN1bH1OA=";
+    rev = "66bca6e3fdfce0f590ca84edc1a6256502636f4b";
+    hash = "sha256-XgmJtkBf5SOgvtwU2x1cJLjEQKEmKnB40oIaoYrUYEQ=";
   };
 
   nativeBuildInputs = [ cmake ];
