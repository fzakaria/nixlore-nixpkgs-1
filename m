From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mihomo-party: 1.5.7 -> 1.5.8
Date: Sat, 09 Nov 2024 21:28:08 +0000
Message-ID: <354854.patch.88a75ac388de@nixpkgs.nixlore.dev>
In-Reply-To: <354854@nixpkgs.nixlore.dev>
References: <354854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354854/commits/88a75ac388de1f798508f7c1f3c5b9fa7b637fec
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index ca721934fa9e..04f536af2b7e 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.5.7";
+  version = "1.5.8";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-2qaKkBA1dav3dTKEPBfjkFO6NxngAFMoYCLl7HgTubg=";
-        aarch64-linux = "sha256-VBSx7RLMatYP0v37gec510jP4mdojOLA2To6UZ28dLY=";
+        x86_64-linux = "sha256-zfvvyOZt8PHEkcPad4fHK6IXvn9MKiK+XkmvjZpVXuE=";
+        aarch64-linux = "sha256-aRl6HEwWsNLg3FNha5b61kEDty65VKVTjsS7cBjDMNQ=";
       };
     in
     fetchurl {
