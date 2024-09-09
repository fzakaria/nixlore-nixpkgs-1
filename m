From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplescreenrecorder: 0.4.4-unstable-2024-08-13 -> 0.4.4
Date: Mon, 09 Sep 2024 07:33:14 +0000
Message-ID: <340704.patch.ede63481d418@nixpkgs.nixlore.dev>
In-Reply-To: <340704@nixpkgs.nixlore.dev>
References: <340704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340704/commits/ede63481d41848486a8034b1edc1b2105ef0a085
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/simplescreenrecorder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index 9b503abab6a1..c9678d7d479e 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -4,7 +4,7 @@
 
 mkDerivation rec {
   pname = "simplescreenrecorder";
-  version = "0.4.4-unstable-2024-08-13";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "MaartenBaert";
