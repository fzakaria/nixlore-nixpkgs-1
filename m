From: "Pablo Andres Dealbera" <dealberapablo07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bazarr: add 156 as a valid SuccessExitStatus
Date: Wed, 14 Aug 2024 17:45:31 +0000
Message-ID: <334675.patch.24be165be331@nixpkgs.nixlore.dev>
In-Reply-To: <334675@nixpkgs.nixlore.dev>
References: <334675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334675/commits/24be165be331e1c53266d60aed3c75bdb23d348b
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index 76a26c2ebbf0..f7b7c8f528e3 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -56,6 +56,7 @@ in
         '';
         Restart = "on-failure";
         KillSignal = "SIGINT";
+        SuccessExitStatus = "0 156";
       };
     };
 
