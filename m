From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update default.nix
Date: Sat, 09 Nov 2024 07:44:10 +0000
Message-ID: <354700.patch.dce27ba0f23b@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/dce27ba0f23b0e0cea1133bc058926caeab6275e
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply nixfmt
---
 pkgs/by-name/dw/dwlmsg/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwlmsg/default.nix b/pkgs/by-name/dw/dwlmsg/default.nix
index 65f66d2a79a2..1098e71d2bf5 100644
--- a/pkgs/by-name/dw/dwlmsg/default.nix
+++ b/pkgs/by-name/dw/dwlmsg/default.nix
@@ -2,7 +2,10 @@ let
 
   nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
 
-  pkgs = import nixpkgs { config = {}; overlays = []; };
+  pkgs = import nixpkgs {
+    config = { };
+    overlays = [ ];
+  };
 
 in
 
