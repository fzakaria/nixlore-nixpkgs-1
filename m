From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gitlab-container-registry: exclude from r-ryantm
Date: Mon, 23 Oct 2023 12:33:32 +0000
Message-ID: <262923.patch.5ae879f4132f@nixpkgs.nixlore.dev>
In-Reply-To: <262923@nixpkgs.nixlore.dev>
References: <262923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262923/commits/5ae879f4132fa2ff3ebc0019005eeefe0a2c4295
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
