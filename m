From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/paperless: fix documentation url
Date: Thu, 12 Sep 2024 00:31:09 +0000
Message-ID: <341278.patch.b8eaa7b34077@nixpkgs.nixlore.dev>
In-Reply-To: <341278@nixpkgs.nixlore.dev>
References: <341278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341278/commits/b8eaa7b34077326c435b5755ae2974b5fde48b1d
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original paperless project is archived

Co-authored-by: Antoine Martin <antoine97.martin@gmail.com>
---
 nixos/modules/services/misc/paperless.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 7cb95a2534cf..e45dded3683d 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -235,7 +235,7 @@ in
 
     systemd.slices.system-paperless = {
       description = "Paperless slice";
-      documentation = [ "https://paperless.readthedocs.io" ];
+      documentation = [ "https://docs.paperless-ngx.com" ];
     };
 
     systemd.tmpfiles.settings."10-paperless" = let
