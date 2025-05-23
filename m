From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] limine: add johnrtitor to maintainers
Date: Fri, 23 May 2025 09:37:22 +0000
Message-ID: <410094.patch.cc77bcf993b8@nixpkgs.nixlore.dev>
In-Reply-To: <410094@nixpkgs.nixlore.dev>
References: <410094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410094/commits/cc77bcf993b8893c01dfecb4b82acc74da9f2b40
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/li/limine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 12dc6377c81c..5b2c52b1c11b 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
       zlib # tinf
     ];
     maintainers = with lib.maintainers; [
+      johnrtitor
       lzcunt
       phip1611
       prince213
