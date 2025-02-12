From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/66] nixos/ollama: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:47 +0000
Message-ID: <381524.patch.ab48affb5aea@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/ab48affb5aea4c8c74d92e11985aca69db939c8b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ollama.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index b26d5b37002d..9fd876ec5869 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -158,7 +158,7 @@ in
 
           This creates a systemd unit `ollama-model-loader.service`.
 
-          Search for models of your choice from: https://ollama.com/library
+          Search for models of your choice from: <https://ollama.com/library>
         '';
       };
       openFirewall = lib.mkOption {
