From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] picocrypt-cli: 2.10 -> 1.48
Date: Thu, 26 Jun 2025 08:24:29 +0000
Message-ID: <420161.patch.b5c6c4f65534@nixpkgs.nixlore.dev>
In-Reply-To: <420161@nixpkgs.nixlore.dev>
References: <420161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420161/commits/b5c6c4f65534f631809639d14aa68a19cd2eecdd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Picocrypt/CLI/releases/tag/1.48
Diff: https://github.com/Picocrypt/CLI/compare/2.10...1.48
---
 pkgs/by-name/pi/picocrypt-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index a115a2997043..2f26a7128ad8 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule rec {
   pname = "picocrypt-cli";
-  version = "2.10";
+  version = "1.48";
 
   src = fetchFromGitHub {
     owner = "Picocrypt";
     repo = "CLI";
     rev = version;
-    hash = "sha256-a9fRbI3yv+K44/TIMqZMgZXRKN/Rh2AJyeTDhJynr4M=";
+    hash = "sha256-A/04tuDwB2nAGWOWNEPt87lwAR/5Co/IjjV7xIcRxUo=";
   };
 
   sourceRoot = "${src.name}/picocrypt";
-  vendorHash = "sha256-F+t/VL9IzBfz8cfpaw+aEPxTPGUq3SbWbyqPWeLrh6E=";
+  vendorHash = "sha256-iVbfvV3BqK40uU9kQaqgIsHmX8i7w1M1MIxnknDP6AM=";
 
   ldflags = [
     "-s"
