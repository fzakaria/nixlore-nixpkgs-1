From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.postgresql: 5.0.0 -> 5.1.3
Date: Thu, 07 Nov 2024 13:23:49 +0000
Message-ID: <354230.patch.0fffd481b7a1@nixpkgs.nixlore.dev>
In-Reply-To: <354230@nixpkgs.nixlore.dev>
References: <354230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354230/commits/0fffd481b7a19c0803f9cfc03718635071583b2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/postgresql/default.nix b/pkgs/development/ocaml-modules/postgresql/default.nix
index 25dddaed08c9..64f1bc6b0254 100644
--- a/pkgs/development/ocaml-modules/postgresql/default.nix
+++ b/pkgs/development/ocaml-modules/postgresql/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "postgresql";
-  version = "5.0.0";
+  version = "5.1.3";
 
   useDune2 = true;
 
@@ -12,7 +12,7 @@ buildDunePackage rec {
     owner = "mmottl";
     repo = "postgresql-ocaml";
     rev = version;
-    sha256 = "1i4pnh2v00i0s7s9pcwz1x6s4xcd77d08gjjkvy0fmda6mqq6ghn";
+    sha256 = "sha256-XyOA7q6r+3osmaQpz61YmMBh0STN6Jdf5gbGX25SYA4=";
   };
 
   nativeBuildInputs = [ postgresql ];
