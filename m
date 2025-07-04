From: "tsandrini" <t@tsandrini.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mktxp: add maintainer tsandrini
Date: Fri, 04 Jul 2025 23:14:32 +0000
Message-ID: <422550.patch.2c19d0b84f87@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550/commits/2c19d0b84f878b45ee9fdbd5f38c5cc3ac289eec
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 398e173ccc21..f1b5256f5369 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -49,7 +49,10 @@ python3Packages.buildPythonApplication {
     description = "Prometheus Exporter for Mikrotik RouterOS devices";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.BonusPlay ];
+    maintainers = [
+      lib.maintainers.BonusPlay
+      lib.maintainers.tsandrini
+    ];
     mainProgram = "mktxp";
   };
 }
