From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] gitlab-pages: exclude from r-ryantm
Date: Mon, 20 Nov 2023 09:27:19 +0000
Message-ID: <268676.patch.8d2bb231a187@nixpkgs.nixlore.dev>
In-Reply-To: <268676@nixpkgs.nixlore.dev>
References: <268676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268676/commits/8d2bb231a187ae55fff79050e546509baf4d1a5f
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 651d67fc39700f6c134462d1890c56273d2505eb)
---
 .../version-management/gitlab/gitlab-pages/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
index 346396a041c5..56275d4947dc 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
@@ -4,6 +4,7 @@ buildGoModule rec {
   pname = "gitlab-pages";
   version = "16.5.0";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
