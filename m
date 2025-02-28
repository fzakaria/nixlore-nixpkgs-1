From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/59] rPackages.salso: fixed build
Date: Fri, 28 Feb 2025 22:52:33 +0000
Message-ID: <385925.patch.ddb4302bb853@nixpkgs.nixlore.dev>
In-Reply-To: <385925@nixpkgs.nixlore.dev>
References: <385925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385925/commits/ddb4302bb8533522f187e020e2c060605edf5f0b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..8bfa048ffc95 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -496,7 +496,7 @@ let
     httpuv = [ pkgs.zlib.dev ];
     clustermq = [ pkgs.zeromq ];
     SAVE = with pkgs; [ zlib bzip2 icu xz pcre ];
-    salso = [ pkgs.cargo ];
+    salso = with pkgs; [ cargo rustc ];
     ymd = with pkgs; [ cargo rustc ];
     arcpbf = [ pkgs.cargo ];
     sdcTable = with pkgs; [ gmp glpk ];
