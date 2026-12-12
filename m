From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pi-hole-v6: 1.23.0 -> 1.24.0
Date: Sat, 12 Dec 2026 14:37:07 +0000
Message-ID: <601378.patch.977020808987@nixpkgs.nixlore.dev>
In-Reply-To: <601378@nixpkgs.nixlore.dev>
References: <601378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601378/commits/977020808987ecab69a10d833ee6e1a2110c8a64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index ea89abf92e5b..8f43b21f1f7c 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.23.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-MLykZvrggKPwApc/uZgfNmv004lRLPsFucjgHH/zFq4=";
+    hash = "sha256-xB6DXXDaf1kPpPfAAq395zMAskj+4/IEKGnuH63MFLc=";
   };
 
   # has no tests
