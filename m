From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: Add support for arm64-darwin
Date: Thu, 15 May 2025 14:46:38 +0000
Message-ID: <407375.patch.821c561d538c@nixpkgs.nixlore.dev>
In-Reply-To: <407375@nixpkgs.nixlore.dev>
References: <407375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407375/commits/821c561d538c0ffa225dd441ca16bde19f175c87
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index b18ca42c7b66..50c2f7c6dfcb 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -21,6 +21,7 @@ let
     platforms = [
       "x86_64-linux"
       "aarch64-darwin"
+      "arm64-darwin"
       "x86_64-darwin"
     ];
     mainProgram = "mongodb-compass";
