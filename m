From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runme: 1.7.7 -> 1.7.8
Date: Thu, 19 Oct 2023 14:32:01 +0000
Message-ID: <262083.patch.823f5bb125d1@nixpkgs.nixlore.dev>
In-Reply-To: <262083@nixpkgs.nixlore.dev>
References: <262083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262083/commits/823f5bb125d1907ac26352e0c8b8e696c7062608
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stateful/runme/compare/v1.7.7...v1.7.8

Changelog: https://github.com/stateful/runme/releases/tag/v1.7.8
---
 pkgs/development/tools/misc/runme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/runme/default.nix b/pkgs/development/tools/misc/runme/default.nix
index 67a69db81426..3795476c3e16 100644
--- a/pkgs/development/tools/misc/runme/default.nix
+++ b/pkgs/development/tools/misc/runme/default.nix
@@ -12,7 +12,7 @@
 
 buildGo121Module rec {
   pname = "runme";
-  version = "1.7.7";
+  version = "1.7.8";
 
   src = fetchFromGitHub {
     owner = "stateful";
