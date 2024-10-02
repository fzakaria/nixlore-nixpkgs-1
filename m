From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlitebrowser: 3.12.2 -> 3.13.0
Date: Wed, 02 Oct 2024 10:58:04 +0000
Message-ID: <345909.patch.d604aca5a029@nixpkgs.nixlore.dev>
In-Reply-To: <345909@nixpkgs.nixlore.dev>
References: <345909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345909/commits/d604aca5a029db2fa7e7551479b270013558e1f9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8db7567216a8d60c395d1fbce798b1b23f7f3122)
---
 pkgs/development/tools/database/sqlitebrowser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
index b13255f57a72..96d9c035be30 100644
--- a/pkgs/development/tools/database/sqlitebrowser/default.nix
+++ b/pkgs/development/tools/database/sqlitebrowser/default.nix
@@ -4,13 +4,13 @@
 
 mkDerivation rec {
   pname = "sqlitebrowser";
-  version = "3.12.2";
+  version = "3.13.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-33iVic0kxemWld+SiHOWGlKFSi5fpk1RtLUiNDr7WNI=";
+    sha256 = "sha256-2U0jnL2hmrxynMxEiObl10bKFAFlCrY2hulZ/Ggqimw=";
   };
 
   # We should be using qscintilla from nixpkgs instead of the vendored version,
