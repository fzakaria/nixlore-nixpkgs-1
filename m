From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patch2pr: 0.21.0 -> 0.22.0
Date: Sat, 24 Feb 2024 10:26:01 +0000
Message-ID: <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
In-Reply-To: <291104@nixpkgs.nixlore.dev>
References: <291104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291104/commits/13fbea497021b9094cb9a02efc1fb03627132b72
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluekeyes/patch2pr/compare/v0.21.0...v0.22.0

Changelog: https://github.com/bluekeyes/patch2pr/releases/tag/v0.22.0
---
 pkgs/by-name/pa/patch2pr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patch2pr/package.nix b/pkgs/by-name/pa/patch2pr/package.nix
index 2bc4b0b5a933..67b5f227bcd4 100644
--- a/pkgs/by-name/pa/patch2pr/package.nix
+++ b/pkgs/by-name/pa/patch2pr/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "patch2pr";
-  version = "0.21.0";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "bluekeyes";
     repo = "patch2pr";
     rev = "v${version}";
-    hash = "sha256-NG6I7tsgmKV5dzBX/f/FxSpfi1pZ5EWMmkIW2l3u6Is=";
+    hash = "sha256-tG0pSXmrWT5PCcR25XngbKAS3q9jKdDKqWdPqA62omE=";
   };
 
-  vendorHash = "sha256-mJ6Gprsh74wCzkqp2zy6F60i7rQusZK8FXLP6Z9XA3Q=";
+  vendorHash = "sha256-Z6BHUD7WrEpUmCaLvrFYCQCSbhPhee+gR5ep1oLzqbE=";
 
   ldflags = [
     "-X main.version=${version}"
