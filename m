From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] esphome: remove globin from maintainers
Date: Wed, 21 May 2025 15:24:11 +0000
Message-ID: <409457.patch.edcbcdc9fa59@nixpkgs.nixlore.dev>
In-Reply-To: <409457@nixpkgs.nixlore.dev>
References: <409457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409457/commits/edcbcdc9fa59b76319ca86014fb9ae2b07dc46c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added in 2019 but no changes since.
---
 pkgs/by-name/es/esphome/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 8b017eb21ff4..42ce5755059e 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -168,7 +168,6 @@ python.pkgs.buildPythonApplication rec {
       gpl3Only # The python codebase and all other parts of this codebase
     ];
     maintainers = with maintainers; [
-      globin
       hexa
     ];
     mainProgram = "esphome";
