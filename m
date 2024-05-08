From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] feat: remove passthru since not being used
Date: Wed, 08 May 2024 20:51:59 +0000
Message-ID: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/14e8a2449eda9cbb8f9ba727b64132a60646d729
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 17b849da7b7a..22bb05812e1e 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -30,8 +30,6 @@ let
     mainProgram = "zap";
   };
 
-  passthru = { inherit sources; };
-
   darwin = stdenv.mkDerivation {
     inherit pname version meta;
 
