From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove explicit update script
Date: Tue, 11 Mar 2025 20:38:44 +0000
Message-ID: <389079.patch.178f303c4f34@nixpkgs.nixlore.dev>
In-Reply-To: <389079@nixpkgs.nixlore.dev>
References: <389079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389079/commits/178f303c4f34e5f846c0f3296d253995081eb690
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/ad/ada/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index 140fe04aa70b..6573c877313e 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -25,8 +25,6 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "ADA_TESTING" false)
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "WHATWG-compliant and fast URL parser written in modern C";
     homepage = "https://github.com/ada-url/ada";
