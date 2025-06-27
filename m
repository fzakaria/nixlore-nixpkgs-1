From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdrtools: add wegank as maintainer
Date: Fri, 27 Jun 2025 12:33:56 +0000
Message-ID: <420515.patch.e46de4648ac3@nixpkgs.nixlore.dev>
In-Reply-To: <420515@nixpkgs.nixlore.dev>
References: <420515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420515/commits/e46de4648ac3ab96226eff2af82fbed76273910d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/cdrtools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
index 1b8e568b1bab..3f61dd45854d 100644
--- a/pkgs/tools/cd-dvd/cdrtools/default.nix
+++ b/pkgs/tools/cd-dvd/cdrtools/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
       gpl2Plus
       lgpl21
     ];
+    maintainers = with maintainers; [ wegank ];
     platforms = with platforms; linux ++ darwin;
     # Licensing issues: This package contains code licensed under CDDL, GPL2
     # and LGPL2. There is a debate regarding the legality of distributing this
