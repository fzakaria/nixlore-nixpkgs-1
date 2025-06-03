From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.xenstore: 2.3.0 -> 2.4.0 Diff: https://github.com/mirage/ocaml-xenstore/compare/v2.3.0...2.4.0 Changelog: https://github.com/mirage/ocaml-xenstore/releases/tag/2.4.0
Date: Tue, 03 Jun 2025 23:19:00 +0000
Message-ID: <413745.patch.4f4d6058f78a@nixpkgs.nixlore.dev>
In-Reply-To: <413745@nixpkgs.nixlore.dev>
References: <413745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413745/commits/4f4d6058f78ac012708477dca7090b235f77c569
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xenstore/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
index 59af30e462e6..b680e6a081d5 100644
--- a/pkgs/development/ocaml-modules/xenstore/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore/default.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage rec {
   pname = "xenstore";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "mirage";
     repo = "ocaml-xenstore";
-    rev = "v${version}";
-    hash = "sha256-LaynsbCE/+2QfbQCOLZi8nw1rqmZtgrwAov9cSxYZw8=";
+    rev = version;
+    hash = "sha256-ghzrsWM5xYpTjY8FsD3GgRTXRWp4JXovsjKALGluAJU=";
   };
 
   propagatedBuildInputs = [ lwt ];
