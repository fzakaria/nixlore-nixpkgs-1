From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] lvm2: 2.03.24 -> 2.03.25
Date: Sat, 01 Jun 2024 14:21:20 +0000
Message-ID: <316437.patch.31f61f5254bf@nixpkgs.nixlore.dev>
In-Reply-To: <316437@nixpkgs.nixlore.dev>
References: <316437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316437/commits/31f61f5254bf27f5e2a73dc058757c40ecf8aeed
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/lvmteam/lvm2/-/blob/v2_03_25/WHATS_NEW
---
 pkgs/os-specific/linux/lvm2/2_03.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
index c4f27ef96ae8..fcd141e3e5fa 100644
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ b/pkgs/os-specific/linux/lvm2/2_03.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.03.24";
-  hash = "sha256-WTxVA7oA+qscbgtKWXuWBex7WIGEXAS/QS6/nRu/oTw=";
+  version = "2.03.25";
+  hash = "sha256-S+pv0uWvnNs+J7SLTvqNiSENm/oT35AOCS5ARyClmx0=";
 }
