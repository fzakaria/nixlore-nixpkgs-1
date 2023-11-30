From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] pkgs/top-level/nohydra/default.nix: expose uninstantiated-drvpaths
Date: Thu, 30 Nov 2023 04:14:05 +0000
Message-ID: <271101.patch.61fe667beac9@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/61fe667beac99e88696f71a7b9a6b4ceb5825139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nohydra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/nohydra/default.nix b/pkgs/top-level/nohydra/default.nix
index 40d06dd74dd4..d86f48f5be01 100644
--- a/pkgs/top-level/nohydra/default.nix
+++ b/pkgs/top-level/nohydra/default.nix
@@ -253,6 +253,7 @@ in
     release-map-system-attrpath-drvpath
     release-map-attrpath-drvpath
     uninstantiated-attrpaths
+    uninstantiated-drvpaths
     unrealised-drvpaths
     release;
 }
