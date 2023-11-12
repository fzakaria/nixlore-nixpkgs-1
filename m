From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clickhouse: drop comment on rustSupport flag
Date: Sun, 12 Nov 2023 11:32:42 +0000
Message-ID: <267033.patch.f5d4318214b6@nixpkgs.nixlore.dev>
In-Reply-To: <267033@nixpkgs.nixlore.dev>
References: <267033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267033/commits/f5d4318214b6f6c93a801d70e64ce9c8536677a4
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just blake3 that's provided in there.

Also verified clickhouse still builds even when this is set to false
---
 pkgs/servers/clickhouse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 41da80bf8311..19a0b5e92340 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -12,7 +12,6 @@
 , darwin
 , findutils
 
-# currently for BLAKE3 hash function
 , rustSupport ? true
 
 , corrosion
