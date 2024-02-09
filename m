From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mariadb_110: 11.0.4 -> 11.0.5
Date: Fri, 09 Feb 2024 08:55:25 +0000
Message-ID: <287437.patch.fbb877d00e39@nixpkgs.nixlore.dev>
In-Reply-To: <287437@nixpkgs.nixlore.dev>
References: <287437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287437/commits/fbb877d00e39c96668c83689fb203cd05e646296
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/mariadb-11-0-5-release-notes/
---
 pkgs/servers/sql/mariadb/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 3ff31ba1d3ab..653c59697abc 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -269,8 +269,9 @@ in
     };
     mariadb_110 = self.callPackage generic {
       # Supported until 2024-06-07
-      version = "11.0.4";
-      hash = "sha256-J2ls3zEVnyJUEOtchmW4VkWhxZmBzlr2vP9sll/u3ms=";
+      # TODO: remove ahead of 24.05 branch-off
+      version = "11.0.5";
+      hash = "sha256-lPs0psFhy7xDZQc/RelM4yqMLJdL45Xse1h+09eUkQs=";
       inherit (self.darwin) cctools;
       inherit (self.darwin.apple_sdk.frameworks) CoreServices;
     };
