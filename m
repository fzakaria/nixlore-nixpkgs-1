From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gitlab-shell: exclude from r-ryantm
Date: Mon, 23 Oct 2023 12:33:34 +0000
Message-ID: <262923.patch.39e0420cdec9@nixpkgs.nixlore.dev>
In-Reply-To: <262923@nixpkgs.nixlore.dev>
References: <262923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262923/commits/39e0420cdec91c9dec48dd69c321f3d9b7755bf4
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/gitlab-shell/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
index 6dd006e029f8..882cb5f53844 100644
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
