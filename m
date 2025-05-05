From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clifm: 1.24 -> 1.25
Date: Mon, 05 May 2025 14:30:46 +0000
Message-ID: <404383.patch.38b025421ac7@nixpkgs.nixlore.dev>
In-Reply-To: <404383@nixpkgs.nixlore.dev>
References: <404383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404383/commits/38b025421ac71f51bdc817f9085c635832e840ee
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/leo-arch/clifm/releases/tag/v1.25
---
 pkgs/by-name/cl/clifm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clifm/package.nix b/pkgs/by-name/cl/clifm/package.nix
index 9adfe65a1401..4dba26a424d3 100644
--- a/pkgs/by-name/cl/clifm/package.nix
+++ b/pkgs/by-name/cl/clifm/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clifm";
-  version = "1.24";
+  version = "1.25";
 
   src = fetchFromGitHub {
     owner = "leo-arch";
     repo = "clifm";
     rev = "v${version}";
-    hash = "sha256-RAxhjDNaNkMSIJaca1NNiMQNaEZ3WDAvaWzN3u/PceA=";
+    hash = "sha256-Q4BzkLclJJGybx6tnOhfRE3X5iFtuYTfbAvSLO7isX4=";
   };
 
   buildInputs = [
