From: "Laurent Flaster" <laurentf84@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/ge/gemini-cli-nightly/package.nix
Date: Tue, 08 Jul 2025 14:41:10 +0000
Message-ID: <423498.patch.dd00db1623ad@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/dd00db1623adb8646a8092cd4269a114080de951
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index 2749b17f08f9..3a14255dcd1a 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -15,7 +15,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
-  version = "0.1.9-unstable-25-07-08";
+  version = "0.1.9-unstable-2025-07-08";
 
   src = fetchFromGitHub {
     owner = "google-gemini";
