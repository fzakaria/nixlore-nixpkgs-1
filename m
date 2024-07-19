From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tests/teleports: ubuntu_font_family -> ubuntu-classic
Date: Fri, 19 Jul 2024 17:25:41 +0000
Message-ID: <328487.patch.029b06454efb@nixpkgs.nixlore.dev>
In-Reply-To: <328487@nixpkgs.nixlore.dev>
References: <328487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328487/commits/029b06454efb4360270fbcca90da42182dfdf68c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleports.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/teleports.nix b/nixos/tests/teleports.nix
index 31f4946a0843..a4293f954a45 100644
--- a/nixos/tests/teleports.nix
+++ b/nixos/tests/teleports.nix
@@ -24,7 +24,7 @@
 
       fonts.packages = with pkgs; [
         # Intended font & helps with OCR
-        ubuntu_font_family
+        ubuntu-classic
       ];
     };
 
