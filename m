From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/42] tev: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:20:01 +0000
Message-ID: <579597.patch.87548274a29d@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/87548274a29d6d32f237c8b3fa5d4d79f29c5d63
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/te/tev/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index 835b8872a65f..e1dfaaf66b2f 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DTEV_DEPLOY=1"
+    "-DTEV_CREATE_METAINFO=1"
   ];
 
   meta = {
