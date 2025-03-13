From: "amusingimpala75" <69653100+amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix formatting
Date: Thu, 13 Mar 2025 01:35:36 +0000
Message-ID: <389411.patch.e147aae0abe4@nixpkgs.nixlore.dev>
In-Reply-To: <389411@nixpkgs.nixlore.dev>
References: <389411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389411/commits/e147aae0abe436bec9c7c19d50e9ab1f76b0807f
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbarlua/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sbarlua/package.nix b/pkgs/by-name/sb/sbarlua/package.nix
index 0096274a137a..1a396ca99e85 100644
--- a/pkgs/by-name/sb/sbarlua/package.nix
+++ b/pkgs/by-name/sb/sbarlua/package.nix
@@ -8,7 +8,8 @@
 }:
 let
   name = "sbarlua";
-in lua54Packages.buildLuaPackage {
+in
+lua54Packages.buildLuaPackage {
   inherit name;
   pname = name;
   version = "0-unstable-2024-10-12";
