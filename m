From: "tri-ler" <tylerh689@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] octoprint.plugins.printtimegenius: 2.3.1 -> 2.3.3
Date: Fri, 14 Jun 2024 22:18:46 +0000
Message-ID: <319926.patch.34aa0de6e45a@nixpkgs.nixlore.dev>
In-Reply-To: <319926@nixpkgs.nixlore.dev>
References: <319926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319926/commits/34aa0de6e45af66d861255f1553e687701161b6a
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
index 090c4e0e852d..56d5ebf5efef 100644
--- a/pkgs/applications/misc/octoprint/plugins.nix
+++ b/pkgs/applications/misc/octoprint/plugins.nix
@@ -233,13 +233,13 @@ in
 
   printtimegenius = buildPlugin rec {
     pname = "printtimegenius";
-    version = "2.3.1";
+    version = "2.3.3";
 
     src = fetchFromGitHub {
       owner = "eyal0";
       repo = "OctoPrint-PrintTimeGenius";
       rev = version;
-      sha256 = "sha256-2lxaTcmPBSdfMmViIfLEbeYWfXZpNVAO4i5Z678gWy0=";
+      sha256 = "sha256-hqm8RShCNpsVbrVXquat5VXqcVc7q5tn5+7Ipqmaw4U=";
     };
 
     propagatedBuildInputs = with super; [
