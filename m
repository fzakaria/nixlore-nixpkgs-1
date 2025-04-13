From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.time-travel: 0-unstable-2025-03-02 -> 0-unstable-2025-02-14
Date: Sun, 13 Apr 2025 13:10:09 +0000
Message-ID: <398353.patch.291b95c7e851@nixpkgs.nixlore.dev>
In-Reply-To: <398353@nixpkgs.nixlore.dev>
References: <398353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398353/commits/291b95c7e851cfb66d5633b19c741afaa9980f2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/time-travel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
index a1894e8b2653..da12b23cccaf 100644
--- a/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "time-travel.yazi";
-  version = "0-unstable-2025-03-02";
+  version = "0-unstable-2025-02-14";
 
   src = fetchFromGitHub {
     owner = "iynaix";
