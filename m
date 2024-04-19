From: "Tobi Bleiker" <tbleiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] znapzend: update declarations for --mailErrorSummaryTo
Date: Fri, 19 Apr 2024 20:20:33 +0000
Message-ID: <305386.patch.3accf6d393ba@nixpkgs.nixlore.dev>
In-Reply-To: <305386@nixpkgs.nixlore.dev>
References: <305386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305386/commits/3accf6d393ba63805c9545fbd741d15ff933bb83
X-GitHub-Login: tbleiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janne Heß <dasJ@users.noreply.github.com>
---
 nixos/modules/services/backup/znapzend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index a97b33ac1f31..7f2c89edbf37 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -316,9 +316,9 @@ in
       };
 
       mailErrorSummaryTo = mkOption {
-        type = str;
+        type = singleLineStr;
         default = "";
-        description = lib.mdDoc ''
+        description = ''
           Email address to send a summary to if "send task(s) failed".
         '';
       };
