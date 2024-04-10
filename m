From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/sev-snp-measure/default.nix
Date: Wed, 10 Apr 2024 17:01:12 +0000
Message-ID: <303158.patch.2cb59d78d359@nixpkgs.nixlore.dev>
In-Reply-To: <303158@nixpkgs.nixlore.dev>
References: <303158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303158/commits/2cb59d78d359a03f6554295b1e5226ca2e162037
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sev-snp-measure/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sev-snp-measure/default.nix b/pkgs/development/python-modules/sev-snp-measure/default.nix
index 0d55d5789580..5293bc1179c0 100644
--- a/pkgs/development/python-modules/sev-snp-measure/default.nix
+++ b/pkgs/development/python-modules/sev-snp-measure/default.nix
@@ -42,6 +42,5 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ msanft ];
     mainProgram = "sev-snp-measure";
-    platforms = lib.platforms.unix;
   };
 }
