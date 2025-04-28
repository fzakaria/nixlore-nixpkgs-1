From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: mark as insecure
Date: Mon, 28 Apr 2025 11:30:03 +0000
Message-ID: <402510.patch.73ace32c2fa1@nixpkgs.nixlore.dev>
In-Reply-To: <402510@nixpkgs.nixlore.dev>
References: <402510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402510/commits/73ace32c2fa1f6993b5ec4488d88d6938c07ada5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index dc0b1d6052d0..ceae22881ffd 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -31,6 +31,7 @@ let
   metaCommon = {
     description = "Multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free";
     homepage = "https://github.com/chen08209/FlClash";
+    knownVulnerabilities = [ "https://github.com/chen08209/FlClash/issues/1131" ];
     license = with lib.licenses; [ gpl3Plus ];
     maintainers = with lib.maintainers; [ ];
   };
