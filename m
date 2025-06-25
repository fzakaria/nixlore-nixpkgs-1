From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] git-lfs: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Wed, 25 Jun 2025 04:15:13 +0000
Message-ID: <419769.patch.e06a51767295@nixpkgs.nixlore.dev>
In-Reply-To: <419769@nixpkgs.nixlore.dev>
References: <419769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419769/commits/e06a51767295a73a9b7f36f9f3d4f6c714fc5b0e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a cherry-pick, as the filename changed and the commit is a treewide.

But identical to the diff for this file from 0cd04d30366f52fe9dd7664fb7decf4b93b1d789.
---
 pkgs/applications/version-management/git-lfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index da5fa88179cc..cecabf2a76e1 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "git-lfs";
     repo = "git-lfs";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-PpNdbvtDAZDT43yyEkUvnhfUTAMM+mYImb3dVbAVPic=";
   };
 
