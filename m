From: "AwesomeQubic" <ThatQubicWah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock: update homepage
Date: Wed, 30 Oct 2024 20:02:25 +0000
Message-ID: <352451.patch.685745c5dea1@nixpkgs.nixlore.dev>
In-Reply-To: <352451@nixpkgs.nixlore.dev>
References: <352451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352451/commits/685745c5dea1931ffac988c870aa0dece12ae876
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sherlock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index 50421ff991b6..84f9fe58d35e 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -74,7 +74,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   meta = {
-    homepage = "https://sherlock-project.github.io/";
+    homepage = "https://sherlockproject.xyz/";
     description = "Hunt down social media accounts by username across social networks";
     license = lib.licenses.mit;
     mainProgram = "sherlock";
