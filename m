From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/openwakeword: fix typo in attribute name
Date: Mon, 30 Oct 2023 23:43:22 +0000
Message-ID: <264477.patch.e3647a1769ff@nixpkgs.nixlore.dev>
In-Reply-To: <264477@nixpkgs.nixlore.dev>
References: <264477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264477/commits/e3647a1769fff52e1bbde66bf3eeb837a246742a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/wyoming/openwakeword.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/wyoming/openwakeword.nix b/nixos/modules/services/audio/wyoming/openwakeword.nix
index f1f734540ca2..987818246bde 100644
--- a/nixos/modules/services/audio/wyoming/openwakeword.nix
+++ b/nixos/modules/services/audio/wyoming/openwakeword.nix
@@ -123,7 +123,7 @@ in
           "${cfg.package}/bin/wyoming-openwakeword"
           "--uri ${cfg.uri}"
           (concatMapStringsSep " " (model: "--preload-model ${model}") cfg.preloadModels)
-          (concatMapStringsSep " " (dir: "--custom-model-dir ${toString dir}") cfg.customModelDirectories)
+          (concatMapStringsSep " " (dir: "--custom-model-dir ${toString dir}") cfg.customModelsDirectories)
           "--threshold ${cfg.threshold}"
           "--trigger-level ${cfg.triggerLevel}"
           "${cfg.extraArgs}"
