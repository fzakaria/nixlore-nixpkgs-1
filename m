From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mihomo-party: mark as insecure"
Date: Sun, 04 May 2025 01:08:23 +0000
Message-ID: <404028.patch.1c9c74626864@nixpkgs.nixlore.dev>
In-Reply-To: <404028@nixpkgs.nixlore.dev>
References: <404028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404028/commits/1c9c74626864cbc556f2c2f739c0a999b3945178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index bef256bd5022..ecdc61aebd4b 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -87,6 +87,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ ];
-    knownVulnerabilities = [ "https://github.com/mihomo-party-org/mihomo-party/issues/706" ];
   };
 }
