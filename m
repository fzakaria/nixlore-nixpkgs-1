From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Formatting
Date: Mon, 30 Oct 2023 15:46:54 +0000
Message-ID: <264387.patch.62afef449867@nixpkgs.nixlore.dev>
In-Reply-To: <264387@nixpkgs.nixlore.dev>
References: <264387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264387/commits/62afef449867be97a7cefb4eb860315f2380f9e5
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/glaxnimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index 613c6e97f46e..4ab5222c54ba 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -68,8 +68,8 @@ stdenv.mkDerivation rec {
 
   # Translation needs to be separately compiled
   # https://gitlab.com/mattbas/glaxnimate/-/issues/648
-  buildFlags = ["translations"];
-  
+  buildFlags = [ "translations" ];
+
   qtWrapperArgs = [ ''--prefix PATH : ${python3WithLibs}/bin'' ];
 
   passthru.tests.version = lib.optionalAttrs stdenv.isLinux (testers.testVersion {
