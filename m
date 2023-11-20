From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] gitlab-shell: exclude from r-ryantm
Date: Mon, 20 Nov 2023 09:27:20 +0000
Message-ID: <268676.patch.60d0c8902267@nixpkgs.nixlore.dev>
In-Reply-To: <268676@nixpkgs.nixlore.dev>
References: <268676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268676/commits/60d0c89022670242d11014ff8852e1e746867477
X-GitHub-Login: con-f-use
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
