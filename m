From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gitaly: exclude from r-ryantm
Date: Fri, 03 Nov 2023 14:50:14 +0000
Message-ID: <265242.patch.b920b5e0f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <265242@nixpkgs.nixlore.dev>
References: <265242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265242/commits/b920b5e0f4a6e33e92930be4336143a0128d1d46
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitaly needs to be updated in sync with the rest of the gitlab packages.

(cherry picked from commit c551817e404af198827f726a1597e190c8226780)
---
 pkgs/applications/version-management/gitlab/gitaly/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitaly/default.nix b/pkgs/applications/version-management/gitlab/gitaly/default.nix
index c78e48c0000f..04792fbfdea6 100644
--- a/pkgs/applications/version-management/gitlab/gitaly/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitaly/default.nix
@@ -13,6 +13,7 @@ let
   commonOpts = {
     inherit version;
 
+    # nixpkgs-update: no auto update
     src = fetchFromGitLab {
       owner = "gitlab-org";
       repo = "gitaly";
