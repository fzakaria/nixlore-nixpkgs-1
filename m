From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harmonia: inline pname
Date: Sun, 11 Aug 2024 12:29:37 +0000
Message-ID: <333897.patch.a2f9b70f7909@nixpkgs.nixlore.dev>
In-Reply-To: <333897@nixpkgs.nixlore.dev>
References: <333897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333897/commits/a2f9b70f79095915fe8c9370f23ecfb1dd0f1320
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/ha/harmonia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
index de2329c69360..529282cdb73d 100644
--- a/pkgs/by-name/ha/harmonia/package.nix
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -17,8 +17,8 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "nix-community";
-    repo = pname;
-    rev = "refs/tags/${pname}-v${version}";
+    repo = "harmonia";
+    rev = "refs/tags/harmonia-v${version}";
     hash = "sha256-S5UU6/JZzp4mJKplhpJjcACr+M1rQCFQFWuyk9Wwumg=";
   };
 
