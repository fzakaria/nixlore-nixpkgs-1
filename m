From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/66] nixos/bosun: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:53 +0000
Message-ID: <381524.patch.9be0c98deeec@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/9be0c98deeec325bc3296b5e33f4325484685c7b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/bosun.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/bosun.nix b/nixos/modules/services/monitoring/bosun.nix
index d701a1a52544..3a1f24fdddc1 100644
--- a/nixos/modules/services/monitoring/bosun.nix
+++ b/nixos/modules/services/monitoring/bosun.nix
@@ -104,7 +104,7 @@ in
           option.
 
           A detailed description of the supported syntax can be found at-spi2-atk
-          https://bosun.org/configuration.html
+          <https://bosun.org/configuration.html>
         '';
       };
 
