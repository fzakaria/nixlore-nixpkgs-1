From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.ffmpeg: 1.2.1 -> 1.2.5 Diff: https://github.com/savonet/ocaml-ffmpeg/compare/v1.2.1...v1.2.5 Changelog: https://github.com/savonet/ocaml-ffmpeg/releases/tag/v1.2.5
Date: Wed, 04 Jun 2025 00:00:17 +0000
Message-ID: <413753.patch.39555097bbb5@nixpkgs.nixlore.dev>
In-Reply-To: <413753@nixpkgs.nixlore.dev>
References: <413753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413753/commits/39555097bbb54c509067ed936cf02e4fb3a1c991
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ffmpeg/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ffmpeg/base.nix b/pkgs/development/ocaml-modules/ffmpeg/base.nix
index f44069429bd4..fa23d08c9d17 100644
--- a/pkgs/development/ocaml-modules/ffmpeg/base.nix
+++ b/pkgs/development/ocaml-modules/ffmpeg/base.nix
@@ -1,13 +1,13 @@
 { lib, fetchFromGitHub }:
 
 rec {
-  version = "1.2.1";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ffmpeg";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-Df+dU7Cd1rgsC/TelPzQ7wYlwsX9MGd8qcYsVN6dyMg=";
+    sha256 = "sha256-MWO8B/L/KHLuq/BIIIidsLbFwGIwt/xj+/M1zEp8Z/8=";
   };
 
   meta = with lib; {
