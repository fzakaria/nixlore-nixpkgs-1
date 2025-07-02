From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-continuwuity: update environmental variable
Date: Wed, 02 Jul 2025 01:30:29 +0000
Message-ID: <421662.patch.49b1bac6e510@nixpkgs.nixlore.dev>
In-Reply-To: <421662@nixpkgs.nixlore.dev>
References: <421662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421662/commits/49b1bac6e510565deea5f37a00924ff8e3d006c2
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change ``CONDUWUIT_CONFIG`` to ``CONTINUWUITY_CONFIG``
---
 nixos/modules/services/matrix/continuwuity.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
index 5170011d3037..c76b55ed5a2e 100644
--- a/nixos/modules/services/matrix/continuwuity.nix
+++ b/nixos/modules/services/matrix/continuwuity.nix
@@ -210,7 +210,7 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       environment = lib.mkMerge [
-        { CONDUWUIT_CONFIG = configFile; }
+        { CONTINUWUITY_CONFIG = configFile; }
         cfg.extraEnvironment
       ];
       startLimitBurst = 5;
