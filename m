From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] terraform-providers: enable update bot
Date: Wed, 16 Oct 2024 06:24:34 +0000
Message-ID: <348969.patch.79e948b67af0@nixpkgs.nixlore.dev>
In-Reply-To: <348969@nixpkgs.nixlore.dev>
References: <348969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348969/commits/79e948b67af0c548c1cdd13f938c0c093a82f800
X-GitHub-Login: growler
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
