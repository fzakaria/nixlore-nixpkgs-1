From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvscode-server: remove bendlas as maintainer
Date: Sun, 25 May 2025 17:30:53 +0000
Message-ID: <410867.patch.d5fcd76db068@nixpkgs.nixlore.dev>
In-Reply-To: <410867@nixpkgs.nixlore.dev>
References: <410867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410867/commits/d5fcd76db0685618a8f82c8a80295b48a6bc5198
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index e50c2c2b9874..36d49ba424d9 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -245,7 +245,6 @@ stdenv.mkDerivation (finalAttrs: {
       dguenther
       ghuntley
       emilytrau
-      bendlas
     ];
     platforms = [
       "x86_64-linux"
