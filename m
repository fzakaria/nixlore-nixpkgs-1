From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nextcloud27: 27.1.8 -> 27.1.9
Date: Wed, 01 May 2024 12:09:06 +0000
Message-ID: <308261.patch.0b7760262ff0@nixpkgs.nixlore.dev>
In-Reply-To: <308261@nixpkgs.nixlore.dev>
References: <308261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308261/commits/0b7760262ff04e97e59be5a5b396fa086028ec30
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://nextcloud.com/changelog/#27-1-9
(cherry picked from commit 5a3bc43078e71d3106f37d5577bf46bc184d88c5)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 1e84dcf31d21..72e7d2cef371 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -61,8 +61,8 @@ in {
   };
 
   nextcloud27 = generic {
-    version = "27.1.8";
-    hash = "sha256-Ciy5vRKCnlOq8XNUPsrQFPCeganXL6YeTEYNhOO47fs=";
+    version = "27.1.9";
+    hash = "sha256-+P4QzLWFNJ+EUQ25tLAgjbfziV2vPXpejxfSNuzEEfU=";
     packages = nextcloud27Packages;
   };
 
