From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gitlab-shell: exclude from r-ryantm
Date: Fri, 03 Nov 2023 14:50:17 +0000
Message-ID: <265242.patch.59965b010202@nixpkgs.nixlore.dev>
In-Reply-To: <265242@nixpkgs.nixlore.dev>
References: <265242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265242/commits/59965b010202df59bca88ef2f8f18eb091a8fefd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39e0420cdec91c9dec48dd69c321f3d9b7755bf4)
---
 .../version-management/gitlab/gitlab-shell/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
index 0bf7b2b2b90d..f74e0c217161 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
@@ -3,6 +3,8 @@
 buildGoModule rec {
   pname = "gitlab-shell";
   version = "14.29.0";
+
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-shell";
