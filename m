From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] whoami: enable tests
Date: Wed, 09 Apr 2025 14:55:01 +0000
Message-ID: <397396.patch.171d8dd21585@nixpkgs.nixlore.dev>
In-Reply-To: <397396@nixpkgs.nixlore.dev>
References: <397396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397396/commits/171d8dd21585187c366888e280ca6ddcac6ad62a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoami/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wh/whoami/package.nix b/pkgs/by-name/wh/whoami/package.nix
index d4fc62fb1109..c456b1140368 100644
--- a/pkgs/by-name/wh/whoami/package.nix
+++ b/pkgs/by-name/wh/whoami/package.nix
@@ -21,8 +21,6 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 0;
 
-  doCheck = false;
-
   meta = {
     description = "Tiny Go server that prints os information and HTTP request to output";
     mainProgram = "whoami";
