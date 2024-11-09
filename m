From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mihomo-party: 1.5.6 -> 1.5.7
Date: Sat, 09 Nov 2024 21:28:07 +0000
Message-ID: <354854.patch.6203bb9ebf01@nixpkgs.nixlore.dev>
In-Reply-To: <354854@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854/commits/6203bb9ebf015817d92a170743283e5f05e91b18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index a0f5d7ce7703..ca721934fa9e 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.6";
+  version = "1.5.7";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-4ipAV9kqK/qYAydXMugDI4RbGe/a5Om+hKz/KwPXXSc=";
-        aarch64-linux = "sha256-Fc5fd8fv9qpuCeFny9jL5h4nnHg5Vi50YAqNlmymEIg=";
+        x86_64-linux = "sha256-2qaKkBA1dav3dTKEPBfjkFO6NxngAFMoYCLl7HgTubg=";
+        aarch64-linux = "sha256-VBSx7RLMatYP0v37gec510jP4mdojOLA2To6UZ28dLY=";
       };
     in
     fetchurl {
