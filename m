From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gitlab-container-registry: exclude from r-ryantm
Date: Fri, 03 Nov 2023 14:50:15 +0000
Message-ID: <265242.patch.17e8c45bc0ae@nixpkgs.nixlore.dev>
In-Reply-To: <265242@nixpkgs.nixlore.dev>
References: <265242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265242/commits/17e8c45bc0aecc50a6b65dcb5d7d95a22c4554ea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ae879f4132fa2ff3ebc0019005eeefe0a2c4295)
---
 .../gitlab/gitlab-container-registry/default.nix                 | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
index 6bc09d2e01b6..44fc1630c196 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-container-registry/default.nix
@@ -5,6 +5,7 @@ buildGoModule rec {
   version = "3.85.0";
   rev = "v${version}-gitlab";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "container-registry";
