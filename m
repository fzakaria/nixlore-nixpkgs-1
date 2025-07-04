From: "Dash Yonah" <193001963+dashyonah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix to v1.0.43
Date: Fri, 04 Jul 2025 09:42:15 +0000
Message-ID: <422361.patch.188aede1034e@nixpkgs.nixlore.dev>
In-Reply-To: <422361@nixpkgs.nixlore.dev>
References: <422361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422361/commits/188aede1034e15a01b19ba6a29a44723342540e1
X-GitHub-Login: dashyonah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 99a4ef459256..a9877d952cd8 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage rec {
   pname = "claude-code";
-  version = "1.0.35";
+  version = "1.0.43";
 
   nodejs = nodejs_20; # required for sandboxed Nix builds on Darwin
 
