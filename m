From: "Stefan Boca" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blucontrol: fix typo allowSubstitues -> allowSubstitutes
Date: Fri, 30 May 2025 04:30:32 +0000
Message-ID: <412242.patch.4efa7be73838@nixpkgs.nixlore.dev>
In-Reply-To: <412242@nixpkgs.nixlore.dev>
References: <412242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412242/commits/4efa7be738387f0da646d5b3173817ec7f280057
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blucontrol/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
index 20b19c45bb8b..714f2cf7f54d 100644
--- a/pkgs/applications/misc/blucontrol/wrapper.nix
+++ b/pkgs/applications/misc/blucontrol/wrapper.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   # trivial derivation
   preferLocalBuild = true;
-  allowSubstitues = false;
+  allowSubstitutes = false;
 
   meta = with lib; {
     description = "Configurable blue light filter";
