From: "Enock Seth Nyamador" <open@enockseth.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix macosx url
Date: Thu, 11 Apr 2024 11:18:05 +0000
Message-ID: <303329.patch.48122e807c4b@nixpkgs.nixlore.dev>
In-Reply-To: <303329@nixpkgs.nixlore.dev>
References: <303329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303329/commits/48122e807c4b8d4ae84968d35c19a08afa5ad8a3
X-GitHub-Login: enockseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/josm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
index f0b4714e42bf..4283d9d92abe 100644
--- a/pkgs/applications/misc/josm/default.nix
+++ b/pkgs/applications/misc/josm/default.nix
@@ -10,7 +10,7 @@ let
       hash = "sha256-iH6g18lJrvfAvtkAaVPSK7vhgdU6oI7X10GkFcwpsBs=";
     };
     macosx = fetchurl {
-      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java17.zip";
+      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java21.zip";
       hash = "sha256-yA+Qf76MbouiLdH9o1Ri8ptbG70YZoI13pBA9Ki61/0=";
     };
     pkg = fetchsvn {
