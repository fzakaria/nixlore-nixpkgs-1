From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] cro-mag-rally: lowercase pname & finalAttrs
Date: Wed, 12 Jun 2024 04:43:20 +0000
Message-ID: <319219.patch.b304159051fa@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/b304159051fa4e15e296cf0d6f408080fc025803
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index 781ddad7fd05..b4a144147784 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation {
-  pname = "CroMagRally";
+  pname = "cro-mag-rally";
   version = "3.0.0-unstable-2023-05-21";
 
   src = fetchFromGitHub {
