From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 5.54.0 -> 5.55.0
Date: Sat, 12 Dec 2026 15:16:54 +0000
Message-ID: <601398.patch.7fa257037242@nixpkgs.nixlore.dev>
In-Reply-To: <601398@nixpkgs.nixlore.dev>
References: <601398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601398/commits/7fa2570372423157877ccab6d540d3b200cd3c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 2d62f3ee8f29..9cc387761c5e 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.54.0";
+  version = "5.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-GnsSHuEDmrKk8tkW5YVo1et6MrziOQGaCRA/SA/sc7E=";
+    hash = "sha256-+SAmLHKMvid0tkR7ktYusTrsx48pjOsYTGbOHwxXv3M=";
   };
 
   postPatch = ''
