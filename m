From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gitlab-pages: exclude from r-ryantm
Date: Mon, 23 Oct 2023 12:33:33 +0000
Message-ID: <262923.patch.651d67fc3970@nixpkgs.nixlore.dev>
In-Reply-To: <262923@nixpkgs.nixlore.dev>
References: <262923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262923/commits/651d67fc39700f6c134462d1890c56273d2505eb
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/gitlab-pages/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
index f06c6d871add..a3f88ea6beee 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
@@ -4,6 +4,7 @@ buildGoModule rec {
   pname = "gitlab-pages";
   version = "16.5.0";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
