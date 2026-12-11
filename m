From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] velocitty: 1.1.1 -> 1.1.2
Date: Fri, 11 Dec 2026 13:09:41 +0000
Message-ID: <600791.patch.a657ef53748d@nixpkgs.nixlore.dev>
In-Reply-To: <600791@nixpkgs.nixlore.dev>
References: <600791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600791/commits/a657ef53748d36ada2b508b6ef32199f045aba5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211130941.DtT8deglY2ihI_Zae4W_0eAbKNLoiLSFHKNANlvPl-s@z>

---
 pkgs/by-name/ve/velocitty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/velocitty/package.nix b/pkgs/by-name/ve/velocitty/package.nix
index c85511c70e51..2413387c890e 100644
--- a/pkgs/by-name/ve/velocitty/package.nix
+++ b/pkgs/by-name/ve/velocitty/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocitty";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "velocitty";
     tag = finalAttrs.version;
-    hash = "sha256-Uj7tLBpspbnjQukXlkg0CqZOcCeCkc2/K1g6j7dSeqY=";
+    hash = "sha256-kpE9DIyKiJL23QXFeDRoNXV+UA6hDVsfBappwZRwUew=";
   };
 
   strictDeps = true;
