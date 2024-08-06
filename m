From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Tidy unused mkDefault
Date: Tue, 06 Aug 2024 10:42:51 +0000
Message-ID: <332689.patch.149cc840f349@nixpkgs.nixlore.dev>
In-Reply-To: <332689@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689/commits/149cc840f349916eb22f6347f88e3eda55960a46
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index d9f3794702a3..996cdf46ed49 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -7,7 +7,6 @@
 let
   inherit (lib)
     literalExpression
-    mkDefault
     mkEnableOption
     mkPackageOption
     mkIf
