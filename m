From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwebrx: 1.2.0 -> 1.2.2
Date: Wed, 17 Apr 2024 19:05:12 +0000
Message-ID: <304871.patch.eb8b6a9e03ed@nixpkgs.nixlore.dev>
In-Reply-To: <304871@nixpkgs.nixlore.dev>
References: <304871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304871/commits/eb8b6a9e03ed20531f4f97d17edf5f1476f66943
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2861440d14ba9404b4afa8fc4f9b4380e79a4745)
---
 pkgs/applications/radio/openwebrx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index 4ca4d369d79c..97d8d37dd19a 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -62,13 +62,13 @@ let
 in
 buildPythonApplication rec {
   pname = "openwebrx";
-  version = "1.2.0";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "jketterl";
     repo = pname;
     rev = version;
-    sha256 = "sha256-7gcgwa9vQT2u8PQusuXKted2Hk0K+Zk6ornSG1K/D4c=";
+    hash = "sha256-i3Znp5Sxs/KtJazHh2v9/2P+3cEocWB5wIpF7E4pK9s=";
   };
 
   propagatedBuildInputs = [
