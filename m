From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: add meta.mainProgram
Date: Wed, 09 Jul 2025 11:35:54 +0000
Message-ID: <423754.patch.cc45743d729b@nixpkgs.nixlore.dev>
In-Reply-To: <423754@nixpkgs.nixlore.dev>
References: <423754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423754/commits/cc45743d729b7dc061d7d63d020403b21e1e3eae
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 6c47a6b6e441..b358adf46c1f 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -238,6 +238,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Intelligent Input Bus, input method framework";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    mainProgram = "ibus";
     maintainers = with lib.maintainers; [ ttuegel ];
   };
 })
