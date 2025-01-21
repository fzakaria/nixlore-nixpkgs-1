From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm_sensors: fix tag name
Date: Tue, 21 Jan 2025 19:35:02 +0000
Message-ID: <375622.patch.0becaa2a8873@nixpkgs.nixlore.dev>
In-Reply-To: <375622@nixpkgs.nixlore.dev>
References: <375622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375622/commits/0becaa2a8873510329f71d47d203f7d001f47f3d
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 6748d60926ac..9fcabb816a74 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -14,7 +14,7 @@
 
 let
   version = "3.6.0";
-  tag = lib.replaceStrings [ "." ] [ "-" ] version;
+  tag = "V" + lib.replaceStrings [ "." ] [ "-" ] version;
 in
 
 stdenv.mkDerivation {
