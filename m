From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/weechat: Retype root option to lib.types.path
Date: Sat, 14 Dec 2024 16:26:29 +0000
Message-ID: <365208.patch.35e7219c0b54@nixpkgs.nixlore.dev>
In-Reply-To: <365208@nixpkgs.nixlore.dev>
References: <365208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365208/commits/35e7219c0b547531526580d95d9d40dcb1849b59
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option represents a path. So use the corresponding type.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/weechat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 3f2740b8ed28..ec64920055b6 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -14,7 +14,7 @@ in
 
     root = lib.mkOption {
       description = "Weechat state directory.";
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/weechat";
     };
 
