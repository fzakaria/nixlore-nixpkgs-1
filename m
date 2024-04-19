From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fcast-receiver: remove uses of lib.mdDoc
Date: Fri, 19 Apr 2024 19:45:12 +0000
Message-ID: <305379.patch.5cbfb939e570@nixpkgs.nixlore.dev>
In-Reply-To: <305379@nixpkgs.nixlore.dev>
References: <305379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305379/commits/5cbfb939e5701d0ea1568916e0b5d521a1f24971
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fcast-receiver.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fcast-receiver.nix b/nixos/modules/programs/fcast-receiver.nix
index 8da07a66e222..2e4e6bf8b242 100644
--- a/nixos/modules/programs/fcast-receiver.nix
+++ b/nixos/modules/programs/fcast-receiver.nix
@@ -11,11 +11,11 @@ in
   };
 
   options.programs.fcast-receiver = {
-    enable = mkEnableOption (lib.mdDoc "FCast Receiver");
+    enable = mkEnableOption "FCast Receiver";
     openFirewall = mkOption {
       type = types.bool;
       default = false;
-      description = lib.mdDoc ''
+      description = ''
         Open ports needed for the functionality of the program.
       '';
     };
