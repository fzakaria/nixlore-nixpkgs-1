From: "mrfluffy" <53239525+mrfluffy-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update ani-cli v4.6 -> v4.8
Date: Wed, 07 Feb 2024 14:41:34 +0000
Message-ID: <287004.patch.e0b6adf57896@nixpkgs.nixlore.dev>
In-Reply-To: <287004@nixpkgs.nixlore.dev>
References: <287004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287004/commits/e0b6adf57896ea659dc39d1d2123389273e87e06
X-GitHub-Login: mrfluffy-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump for ani-cli from v4.6 -> v4.8
---
 pkgs/applications/video/ani-cli/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 389d00dc1a41..b5fb737ad164 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -21,13 +21,13 @@ assert withMpv || withVlc || withIina;
 
 stdenvNoCC.mkDerivation rec {
   pname = "ani-cli";
-  version = "4.6";
+  version = "4.8";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ani-cli";
     rev = "v${version}";
-    hash = "sha256-ahyCD4QsYyb3xtNK03HITeF0+hJFIHZ+PAjisuS/Kdo=";
+    hash = "sha256-itjLg+TJxKo/sg+wnkyigv/LChon4xrx497SDBiEtzM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -56,8 +56,9 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/pystardust/ani-cli";
     description = "A cli tool to browse and play anime";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ skykanin ];
+    maintainers = with maintainers; [ skykanin mrfluffy-dev ];
     platforms = platforms.unix;
     mainProgram = "ani-cli";
   };
 }
+
