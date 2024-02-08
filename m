From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.archive: added dependency
Date: Thu, 08 Feb 2024 10:15:14 +0000
Message-ID: <287213.patch.7c2cd2676b11@nixpkgs.nixlore.dev>
In-Reply-To: <287213@nixpkgs.nixlore.dev>
References: <287213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287213/commits/7c2cd2676b11c231881fb356285f820b942e066f
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8170f1b957db..01a960a5bb2a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -525,6 +525,7 @@ let
     fftw = [ pkgs.pkg-config ];
     gdtools = [ pkgs.pkg-config ];
     SuperGauss = [ pkgs.pkg-config pkgs.fftw.dev];
+    archive = [ pkgs.libarchive];
     jqr = [ pkgs.jq.lib ];
     kza = [ pkgs.pkg-config ];
     lwgeom = with pkgs; [ pkg-config proj.dev sqlite.dev ];
