From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] gitlab-workhorse: exclude from r-ryantm
Date: Fri, 03 Nov 2023 14:50:18 +0000
Message-ID: <265242.patch.8697b24f6b27@nixpkgs.nixlore.dev>
In-Reply-To: <265242@nixpkgs.nixlore.dev>
References: <265242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265242/commits/8697b24f6b27f5ef5b43483bef5bb30eafbb4a1b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8194b09c70ddf4151e6a57d6adf897872d8a92d)
---
 .../version-management/gitlab/gitlab-workhorse/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
index 9f7de2e35353..2d364df975a2 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix
@@ -7,6 +7,7 @@ buildGoModule rec {
 
   version = "16.5.0";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = data.owner;
     repo = data.repo;
