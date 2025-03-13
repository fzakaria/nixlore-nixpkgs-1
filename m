From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] sby: remove rcoeurjoly from maintainers
Date: Thu, 13 Mar 2025 03:19:57 +0000
Message-ID: <389421.patch.4f1d9e2ebdc8@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/4f1d9e2ebdc88a630a3f584b19c3257cd19a24ed
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sby/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index 4fa432b7a7dd..157b6f3583b8 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      rcoeurjoly
     ];
     mainProgram = "sby";
     platforms = lib.platforms.all;
