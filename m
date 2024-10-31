From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lighthouse: add `package` option to service
Date: Thu, 31 Oct 2024 06:07:46 +0000
Message-ID: <285005.c2449068617@nixpkgs.nixlore.dev>
In-Reply-To: <285005@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005#issuecomment-2449068617
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed my syntax error

```diff
diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
index 2c5e3d2bff7f..247174028adc 100644
--- a/nixos/modules/services/blockchain/ethereum/lighthouse.nix
+++ b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
@@ -216,7 +216,7 @@ in
         example = "";
       };

-      package = lib.mkPackageOption pkgs "lighthouse";
+      package = lib.mkPackageOption pkgs "lighthouse" { };
     };
   };

```
