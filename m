From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/44] remove python include
Date: Tue, 10 Dec 2024 14:18:38 +0000
Message-ID: <363935.patch.4cd09f7632bf@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/4cd09f7632bf5e3be36932b7e2b506696cbb118b
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rpds-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 8580e48be6d5..8ad62895a105 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     rustPlatform.maturinBuildHook
     cargo
     rustc
-    python3
+    #python3
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
