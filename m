From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.gfilogisreg: fixed build
Date: Sun, 10 Mar 2024 20:23:13 +0000
Message-ID: <294813.patch.7e86052cdee8@nixpkgs.nixlore.dev>
In-Reply-To: <294813@nixpkgs.nixlore.dev>
References: <294813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294813/commits/7e86052cdee88938617a4a8f0fb1b58c2646b8e9
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2082dff7a3a5..a44dc6b56ec2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -513,6 +513,7 @@ let
     QF = [ pkgs.gsl ];
     PICS = [ pkgs.gsl ];
     RationalMatrix = [ pkgs.pkg-config pkgs.gmp.dev];
+    gfilogisreg = [ pkgs.gmp.dev ];
     RcppCWB = [ pkgs.pkg-config pkgs.pcre2 ];
     redux = [ pkgs.pkg-config ];
     rrd = [ pkgs.pkg-config ];
