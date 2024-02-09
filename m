From: "rasmus-kirk" <mail@rasmuskirk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: fix log level bounds to match the transmission wiki
Date: Fri, 09 Feb 2024 19:51:39 +0000
Message-ID: <287561.patch.22830500f05a@nixpkgs.nixlore.dev>
In-Reply-To: <287561@nixpkgs.nixlore.dev>
References: <287561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287561/commits/22830500f05aa9954f32b2c6da75061531325534
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 5dd02eb33163..a9fb123b981e 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -74,7 +74,7 @@ in
             description = lib.mdDoc "";
           };
           options.message-level = mkOption {
-            type = types.ints.between 0 3;
+            type = types.ints.between 0 6;
             default = 2;
             description = lib.mdDoc "Set verbosity of transmission messages.";
           };
