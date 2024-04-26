From: "Toni Corvera" <outlyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcs: correct license to lgpl21Plus
Date: Fri, 26 Apr 2024 01:36:39 +0000
Message-ID: <306891.patch.5133eeab2dc4@nixpkgs.nixlore.dev>
In-Reply-To: <306891@nixpkgs.nixlore.dev>
References: <306891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306891/commits/5133eeab2dc4af9bafe41a0da51e5a0a7e5774c2
X-GitHub-Login: outlyer-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vcs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vcs/default.nix b/pkgs/applications/video/vcs/default.nix
index e21e3a98f1f7..63a998913473 100644
--- a/pkgs/applications/video/vcs/default.nix
+++ b/pkgs/applications/video/vcs/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Generates contact sheets from video files";
     homepage = "http://p.outlyer.net/vcs";
-    license = licenses.cc-by-nc-sa-30;
+    license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ elitak ];
     platforms = with platforms; unix;
     mainProgram = "vcs";
