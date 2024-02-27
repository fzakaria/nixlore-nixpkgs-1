From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: 11.3.1 -> 11.3.4
Date: Tue, 27 Feb 2024 16:16:23 +0000
Message-ID: <291873.patch.04108ea99090@nixpkgs.nixlore.dev>
In-Reply-To: <291873@nixpkgs.nixlore.dev>
References: <291873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291873/commits/04108ea9909023efc6a44e10744a4434279a18cc
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rmcrackan/Libation/compare/v11.3.1...v11.3.4

Changelog: https://github.com/rmcrackan/Libation/releases/tag/v11.3.4
---
 pkgs/by-name/li/libation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 5a54f2d30a82..1b7fa2347fe1 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -19,13 +19,13 @@
 
 buildDotnetModule rec {
   pname = "libation";
-  version = "11.3.1";
+  version = "11.3.4";
 
   src = fetchFromGitHub {
     owner = "rmcrackan";
     repo = "Libation";
     rev = "v${version}";
-    hash = "sha256-oTqV1pmjjxzLdvEIUmg3cRFhnPG69yHMbSd9ZBv+XVE=";
+    hash = "sha256-8MEHXesLIS0E9R70vcxB2Nu/hFutfREudVZBdkhrHrE=";
   };
 
   sourceRoot = "${src.name}/Source";
