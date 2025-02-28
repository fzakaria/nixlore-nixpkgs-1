From: "Lysander Mealy" <19551513+lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bettercap: use buildGoModule instead of buildGo122Module
Date: Fri, 28 Feb 2025 23:28:40 +0000
Message-ID: <385937.patch.e4e421126c2c@nixpkgs.nixlore.dev>
In-Reply-To: <385937@nixpkgs.nixlore.dev>
References: <385937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385937/commits/e4e421126c2cd8fcb37d03b51057633b577ad3b5
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bettercap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
index 8af86ce2a99b..bfd218f38753 100644
--- a/pkgs/by-name/be/bettercap/package.nix
+++ b/pkgs/by-name/be/bettercap/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
   pkg-config,
   libpcap,
