From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termshot: 0.5.0 -> 0.6.0
Date: Mon, 30 Jun 2025 16:10:20 +0000
Message-ID: <421284.patch.95e14350d668@nixpkgs.nixlore.dev>
In-Reply-To: <421284@nixpkgs.nixlore.dev>
References: <421284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421284/commits/95e14350d668144c6f7a584b2429c0f6bf85be67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/homeport/termshot/releases/tag/v0.6.0
Diff: https://github.com/homeport/termshot/compare/v0.5.0...v0.6.0
(cherry picked from commit 1bf0a5bd750d9702d1d1da42336695b060198b5f)
---
 pkgs/by-name/te/termshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/termshot/package.nix b/pkgs/by-name/te/termshot/package.nix
index 52c62b373ce0..0680c614457d 100644
--- a/pkgs/by-name/te/termshot/package.nix
+++ b/pkgs/by-name/te/termshot/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "termshot";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "homeport";
     repo = "termshot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fk1Xlgf6WR6dAekv7gZXPfKTEvbnk7FT+mn8UYFbQnQ=";
+    hash = "sha256-utaQhUBpFUpxqE+cEJqlQHyJXSo/4UzrA2uqUd88uaM=";
   };
 
-  vendorHash = "sha256-RuIn4JNt4c47p2uiLtmCVYyY0/K1kJpmUboXHA5vhew=";
+  vendorHash = "sha256-3fUvl772pscrQv2wJkRX5wBhAt9fmfIPI7FGq7h7Fqw=";
 
   ldflags = [
     "-s"
