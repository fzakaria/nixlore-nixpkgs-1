From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/weechat: Add and remove some blank lines for consistency
Date: Sat, 14 Dec 2024 16:26:27 +0000
Message-ID: <365208.patch.fab596794bdd@nixpkgs.nixlore.dev>
In-Reply-To: <365208@nixpkgs.nixlore.dev>
References: <365208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365208/commits/fab596794bdd44e692befaf0194651b8c73d8afb
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/weechat.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/weechat.nix b/nixos/modules/services/misc/weechat.nix
index 4b7f9dc4e022..3c786d71321e 100644
--- a/nixos/modules/services/misc/weechat.nix
+++ b/nixos/modules/services/misc/weechat.nix
@@ -4,23 +4,26 @@
   pkgs,
   ...
 }:
+
 let
   cfg = config.services.weechat;
 in
-
 {
   options.services.weechat = {
     enable = lib.mkEnableOption "weechat";
+
     root = lib.mkOption {
       description = "Weechat state directory.";
       type = lib.types.str;
       default = "/var/lib/weechat";
     };
+
     sessionName = lib.mkOption {
       description = "Name of the `screen` session for weechat.";
       default = "weechat-screen";
       type = lib.types.str;
     };
+
     binary = lib.mkOption {
       type = lib.types.path;
       description = "Binary to execute.";
