From: "gnuion" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:14 +0000
Message-ID: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/ac4f42209281db3dbee39c5a6e660a75b28e0ada
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chart-releaser/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index 915ae131a667..8f1afa846861 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -12,8 +12,6 @@ buildGoModule rec {
   pname = "chart-releaser";
   version = "1.6.1";
 
-  # 0102fa30dd78df0d0f8093c4607e6080972ff82d
-
   src = fetchFromGitHub {
     owner = "helm";
     repo = pname;
@@ -59,7 +57,7 @@ buildGoModule rec {
     description = "Hosting Helm Charts via GitHub Pages and Releases";
     homepage = "https://github.com/helm/chart-releaser";
     license = licenses.asl20;
-    # maintainers = with maintainers; [ atkinschang ];
+    maintainers = with maintainers; [ gnuion ];
     mainProgram = "cr";
   };
 }
