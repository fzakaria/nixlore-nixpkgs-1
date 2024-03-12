From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psst: unstable-2024-03-04 -> unstable-2024-03-19
Date: Tue, 12 Mar 2024 03:49:23 +0000
Message-ID: <295215.patch.4e47cc35c98d@nixpkgs.nixlore.dev>
In-Reply-To: <295215@nixpkgs.nixlore.dev>
References: <295215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295215/commits/4e47cc35c98dc48b79bc038c427b41bd33b6fad2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
index 46958b01bd1c..4c0d0fdda65c 100644
--- a/pkgs/applications/audio/psst/default.nix
+++ b/pkgs/applications/audio/psst/default.nix
@@ -16,7 +16,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "psst";
-  version = "unstable-2024-03-04";
+  version = "unstable-2024-03-19";
 
   src = fetchFromGitHub {
     owner = "jpochyla";
