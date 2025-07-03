From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/backrest: added to release notes
Date: Thu, 03 Jul 2025 13:30:57 +0000
Message-ID: <422093.patch.042ce5571064@nixpkgs.nixlore.dev>
In-Reply-To: <422093@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093/commits/042ce55710640888dc707bd24808008c0135edb3
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/backrest.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
index 852abcf68dbe..910ef38694b9 100644
--- a/nixos/modules/services/backup/backrest.nix
+++ b/nixos/modules/services/backup/backrest.nix
@@ -53,16 +53,19 @@ in
       ];
       description = "The path of the Backrest config file";
       default = "${cfg.rootDirectory}/config.json";
+      defaultText = "\"\${cfg.rootDirectory}/config.json\"";
     };
     dataDirectory = mkOption {
       type = types.str;
       description = "The path of the Backrest data directory. This is not to be confused with the target repository location.";
       default = "${cfg.rootDirectory}/data";
+      defaultText = "\"\${cfg.rootDirectory}/data\"";
     };
     cacheDirectory = mkOption {
       type = types.str;
       description = "The path of the Backrest cache directory";
       default = "${cfg.rootDirectory}/cache";
+      defaultText = "\"\${cfg.rootDirectory}/cache\"";
     };
   };
 
