From: "Scharada" <scharada@marmels.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2024.12.6 -> 2024.12.13
Date: Mon, 16 Dec 2024 21:56:05 +0000
Message-ID: <365707.patch.8c197c009d44@nixpkgs.nixlore.dev>
In-Reply-To: <365707@nixpkgs.nixlore.dev>
References: <365707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365707/commits/8c197c009d4435f3c6913aba309c8d6f27cf177e
X-GitHub-Login: ScharadaValcta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index f25fc13ed613..4f21023a6bb8 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -17,13 +17,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2024.12.6";
+  version = "2024.12.13";
   pyproject = true;
 
   src = fetchPypi {
-    inherit version;
     pname = "yt_dlp";
-    hash = "sha256-dD2+CB6ocb4/X/CD4s2V2oZt6nc/xwrmsQmDjPv3KsQ=";
+    inherit version;
+    hash = "sha256-d+Fa+51GDstylKObteOdyfTopl86N+9NtYgAuU0JVRE=";
   };
 
   build-system = with python3Packages; [
