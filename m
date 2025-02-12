From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/66] nixos/zerotierone: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:13 +0000
Message-ID: <381524.patch.8909939b6983@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/8909939b69831cb1dd1fd536f30c599cb46c3e46
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zerotierone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index ad6a74cc1b44..ebf800cf3f26 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -43,7 +43,7 @@ in
     description = ''
       Optional configuration to be written to the Zerotier JSON-based local.conf.
       If set, the configuration will be symlinked to `/var/lib/zerotier-one/local.conf` at build time.
-      To understand the configuration format, refer to https://docs.zerotier.com/config/#local-configuration-options.
+      To understand the configuration format, refer to <https://docs.zerotier.com/config/#local-configuration-options>.
     '';
     example = {
       settings.allowTcpFallbackRelay = false;
