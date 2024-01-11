From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove comment
Date: Thu, 11 Jan 2024 09:04:28 +0000
Message-ID: <280220.patch.a84299becf80@nixpkgs.nixlore.dev>
In-Reply-To: <280220@nixpkgs.nixlore.dev>
References: <280220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280220/commits/a84299becf80c32e20bcf2620bfc31591c94b2de
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/solarus-quest-editor/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/solarus-quest-editor/default.nix b/pkgs/development/tools/solarus-quest-editor/default.nix
index 0c26eac18da3..bbb39b9af353 100644
--- a/pkgs/development/tools/solarus-quest-editor/default.nix
+++ b/pkgs/development/tools/solarus-quest-editor/default.nix
@@ -24,9 +24,6 @@ mkDerivation rec {
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
   ];
 
-  # preInstall = ''
-  #   cp -vr ../assets ./bin/assets
-  # '';
 
   # Custom post-install phase
   postInstall = ''
