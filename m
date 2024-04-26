From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] removed trailing whitespace
Date: Fri, 26 Apr 2024 21:48:54 +0000
Message-ID: <307074.patch.868983d83e98@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/868983d83e98b40d1ec87e5f732bb0a895e43efc
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 13159b0f0044..a8e1a2fd0732 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -11,7 +11,7 @@ let
   ;
 in
 {
-  options = 
+  options =
   let
     mkOption = lib.mkOption;
     nullOr = lib.types.nullOr;
@@ -62,7 +62,7 @@ in
         pkgs.bash
       ];
       serviceConfig = with builtins; {
-        ExecStart = "${cfg.package}/bin/temp-throttle -c " + 
+        ExecStart = "${cfg.package}/bin/temp-throttle -c " +
           toFile "temp-throttle.conf" configFile;
         Type = "simple";
       };
