From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove nix-update-script
Date: Tue, 11 Mar 2025 20:38:45 +0000
Message-ID: <389079.patch.6c7903b22aff@nixpkgs.nixlore.dev>
In-Reply-To: <389079@nixpkgs.nixlore.dev>
References: <389079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389079/commits/6c7903b22aff8ba30e1464cc3f4e9028ec76267e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/ad/ada/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index 6573c877313e..c367f080ea9c 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
