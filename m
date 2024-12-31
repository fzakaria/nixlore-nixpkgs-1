From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] antora-lunr-extension: conventionally sort fetch attributes
Date: Tue, 31 Dec 2024 15:36:17 +0000
Message-ID: <369703.patch.031e8ea9ef4c@nixpkgs.nixlore.dev>
In-Reply-To: <369703@nixpkgs.nixlore.dev>
References: <369703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369703/commits/031e8ea9ef4c3135588e1272f4f2b3456cacb337
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antora-lunr-extension/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antora-lunr-extension/package.nix b/pkgs/by-name/an/antora-lunr-extension/package.nix
index c4eb14a9996f..35948b865d8f 100644
--- a/pkgs/by-name/an/antora-lunr-extension/package.nix
+++ b/pkgs/by-name/an/antora-lunr-extension/package.nix
@@ -10,10 +10,10 @@ buildNpmPackage rec {
   version = "1.0.0-alpha.8";
 
   src = fetchFromGitLab {
-    hash = "sha256-GplCwhUl8jurD4FfO6/T3Vo1WFjg+rtAjWeIh35unk4=";
     owner = "antora";
     repo = pname;
     rev = "v${version}";
+    hash = "sha256-GplCwhUl8jurD4FfO6/T3Vo1WFjg+rtAjWeIh35unk4=";
   };
 
   npmDepsHash = "sha256-EtjZL6U/uSGSYSqtuatCkdWP0NHxRuht13D9OaM4x00=";
