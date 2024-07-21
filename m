From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yt-dlp: add curl impersonation support
Date: Sun, 21 Jul 2024 23:10:06 +0000
Message-ID: <329015.patch.9f13d0bce28f@nixpkgs.nixlore.dev>
In-Reply-To: <329015@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015/commits/9f13d0bce28f43075239e85ddef104718c9ac392
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index eeb36b47145b..f61baab5e190 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     brotli
     certifi
+    curl-cffi
     mutagen
     pycryptodomex
     requests
