From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam26Packages.erlfmt: 1.6.1 -> 1.6.2
Date: Fri, 25 Apr 2025 14:33:36 +0000
Message-ID: <401778.patch.c56c5bc33e42@nixpkgs.nixlore.dev>
In-Reply-To: <401778@nixpkgs.nixlore.dev>
References: <401778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401778/commits/c56c5bc33e4228355c046186578dd06ad877393b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/erlfmt/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
index 405aec021fc3..6483fdecddd6 100644
--- a/pkgs/development/beam-modules/erlfmt/default.nix
+++ b/pkgs/development/beam-modules/erlfmt/default.nix
@@ -1,19 +1,21 @@
 {
   fetchFromGitHub,
-  rebar3Relx,
   lib,
+  rebar3Relx,
 }:
 
 rebar3Relx rec {
   pname = "erlfmt";
-  version = "1.6.1";
+  version = "1.6.2";
   releaseType = "escript";
+
   src = fetchFromGitHub {
     owner = "WhatsApp";
     repo = "erlfmt";
-    sha256 = "sha256-O7+7dMgmnNd9hHuRcJqMAI0gmONz5EO3qSlUC3tufh0=";
-    rev = "v${version}";
+    hash = "sha256-tBgDCMPYXaAHODQ2KOH1kXmd4O31Os65ZinoU3Bmgdw=";
+    tag = "v${version}";
   };
+
   meta = with lib; {
     homepage = "https://github.com/WhatsApp/erlfmt";
     description = "Automated code formatter for Erlang";
