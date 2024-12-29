From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] rockcraft: disable broken test due to dependency difference in nixpkgs
Date: Sun, 29 Dec 2024 22:06:25 +0000
Message-ID: <369246.patch.78ef63e579e9@nixpkgs.nixlore.dev>
In-Reply-To: <369246@nixpkgs.nixlore.dev>
References: <369246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369246/commits/78ef63e579e96da1bc293056d9b237983c18576f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
index 38bf29563dd2..15857bf97414 100644
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ b/pkgs/by-name/ro/rockcraft/package.nix
@@ -48,6 +48,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   disabledTests = [
+    "test_project_all_platforms_invalid"
     "test_run_init_flask"
     "test_run_init_django"
   ];
