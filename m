From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/pkgs-config: remove zeroadPackages
Date: Mon, 24 Mar 2025 01:27:30 +0000
Message-ID: <392576.patch.7c01311b31e9@nixpkgs.nixlore.dev>
In-Reply-To: <392576@nixpkgs.nixlore.dev>
References: <392576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392576/commits/7c01311b31e93d3aa6b538e6e424b8aae79b2bd2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from https://github.com/NixOS/nixpkgs/commit/0ff15f60052526e7225332317f122898179f0ead
---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index c22ec05b724a..8c8d1686c70d 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -26,7 +26,6 @@
         sourceHanPackages
         zabbix50
         zabbix60
-        zeroadPackages
         ;
 
       # Make sure haskell.compiler is included, so alternative GHC versions show up,
