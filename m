From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/75] terraform-providers: enable update bot
Date: Wed, 16 Oct 2024 04:54:10 +0000
Message-ID: <348958.patch.e95fba56b902@nixpkgs.nixlore.dev>
In-Reply-To: <348958@nixpkgs.nixlore.dev>
References: <348958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348958/commits/e95fba56b90263004da1329a70ccf233e6067a7d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix          | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 9e4d3d824f7b..a770622cc76b 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -45,8 +45,6 @@ let
           name = "source-${rev}";
           inherit owner repo rev hash;
         };
-        # nixpkgs-update: no auto update
-        # easier to update all providers together
 
         meta = {
           inherit homepage;
