From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: 11.18.1 -> 11.19.0
Date: Mon, 07 Oct 2024 21:42:47 +0000
Message-ID: <347180.patch.0024a0fb00f6@nixpkgs.nixlore.dev>
In-Reply-To: <347180@nixpkgs.nixlore.dev>
References: <347180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347180/commits/0024a0fb00f6e6ede31d80d701b5fa54b64f784f
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://blog.ablaze.one/4541/2024-09-21/
Git changelog: Floorp-Projects/Floorp@v11.18.1...v11.19.0

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(manually cherry picked from commit 94b5ecfb9502a5290583f86fe9ce04df5ba800ae)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index dcb53249ed4d..20bc461ec262 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -9,7 +9,7 @@
 
 ((buildMozillaMach rec {
   pname = "floorp";
-  packageVersion = "11.18.1";
+  packageVersion = "11.19.0";
   applicationName = "Floorp";
   binaryName = "floorp";
   branding = "browser/branding/official";
@@ -24,7 +24,7 @@
     repo = "Floorp";
     fetchSubmodules = true;
     rev = "v${packageVersion}";
-    hash = "sha256-w7b3s8/ekDzGbjbdqK/9W9S5e79fbE9ftJkSsz2sQtA=";
+    hash = "sha256-Sk7oMegNr01tLC1BXpUuImg03C6lEEhaVTSjISV9xAE=";
   };
 
   extraConfigureFlags = [
